From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Mon, 03 Aug 2020 23:16:59 +0000
Message-ID: <29661.c668285987@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-668285987
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Thanks, you're right: the error message appears much before the building ends on error.

The first error appears ca. 440 lines before the build eventually ends: [logs here](https://pastebin.com/3fEptT0g)
There are two types of recurring errors, both seems related to `std::vector<llvm::StringRef>`

The most frequent is:
`error: no matching function for call to 'std::vector<llvm::StringRef>::vector(std::vector<std::__cxx11::basic_string<char> >)'
         uniques(uniqueEnumsInOrder(enums))`

This one appears repeatedly close to the end of the build:
`error: conversion from 'vector<std::__cxx11::basic_string<char>>' to non-scalar type 'vector<llvm::StringRef>' requested`

On stackoverflow someone seem to have had a similar issue: https://stackoverflow.com/questions/46893355/llvm-build-error-due-to-no-matching-function . He says he had to switch from gcc 7.2.0 back to gcc 5.4.0 for compilation to succeed. That does not seem a viable solution.

this is the nix expression used for nix-build:

    with import <nixpkgs> {}; {

    clingEnv = stdenv.mkDerivation rec {
      name = "cling";

     clingSrc = fetchFromGitHub {
        owner = "root-project";
        repo = "cling";
        rev = "4b5ad54a0ab4a9d669cc416825832f96901d1774";
        sha256 = "0dw1xf586iya5a1pd6vxl4larl2y8a9qxxv9h11qhlawp49csfwx";
      };

      clangSrc = fetchgit {
        url = "http://root.cern.ch/git/clang.git";
        rev = "58199aaa59e063e6386d5672178af1bfce184f2b"; # This is the head of the cling-patches branch
        sha256 = "1qjhi7sjh0wv9p0z30k6xd7jchfl2312cy5fshm070vx6rvf4wqx";
      };

      llvmSrc = fetchgit {
        url = "http://root.cern.ch/git/llvm.git";
        rev = "3c8af5480a208e84dc6ffc24285611c15b51177b"; # head
        sha256 = "0xnc6v53d7ddn0k2zfxhjy93fpfhlq37glxdck5ds7li212rgir0";
       };

      unpackPhase = ''
        runHook preUnpack

        cp -r "$llvmSrc/." .
        chmod u+w ./tools
        mkdir -p ./tools/cling && cp -r "$clingSrc/." ./tools/cling
        mkdir -p ./tools/clang && cp -r "$clangSrc/." ./tools/clang

        chmod -R u+w .

        runHook postUnpack
      '';

      nativeBuildInputs = [ cmake makeWrapper python ];
      buildInputs = [ libffi ];

      cmakeFlags = [
        "-DLLVM_ENABLE_FFI=ON"
        "-DLLVM_ENABLE_RTTI=ON"
        "-DLLVM_INSTALL_UTILS=ON"
        "-DLLVM_ENABLE_ASSERTIONS=ON"
      ];

      postInstall = ''
        wrapProgram $out/bin/cling --add-flags "-idirafter ${glibc.dev}/include"
      '';
    };
    }
