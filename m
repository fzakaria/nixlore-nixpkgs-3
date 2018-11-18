From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding Clang to the buildInputs breaks G++/GCC linkage step
Date: Sun, 18 Nov 2018 21:19:26 +0000
Message-ID: <29877.c439726744@nixpkgs.nixlore.dev>
In-Reply-To: <29877@nixpkgs.nixlore.dev>
References: <29877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29877#issuecomment-439726744
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly this "works". g++ and clang++ are able to compile and link correctly.

Yes, gcc6 version is 32bit only and clang_6 version is 64bit version only. Don't ask me why, I do not understand why one is 32bit and other 64bit, I would expect both to be 32bit versions - pkgsi686Linux...

pkgs.pkgsi686Linux.stdenv.mkDerivation rec {
  name = "clang_with_gcc_test";
  buildInputs = [
      gcc6
      clang_6
    ];
  }
