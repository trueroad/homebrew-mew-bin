class MewBin < Formula
  desc "Binary of Messaging in the Emacs World"
  homepage "https://www.mew.org/"
  url "https://github.com/kazu-yamamoto/Mew/archive/refs/tags/v7.1.tar.gz"
  sha256 "c7df4f8050e07d9d52ba0555411df5b9f0dbf8e0dda9277f7939e03236e7b4ec"
  head "https://github.com/kazu-yamamoto/Mew.git", branch: "main"
  license "BSD-3-Clause"

  def install
    Dir.chdir("bin") do
      system "./configure", "--disable-silent-rules", *std_configure_args
      system "make", "install"
    end
  end
end
