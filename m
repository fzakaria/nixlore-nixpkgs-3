From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add libgccjit
Date: Thu, 07 May 2020 02:54:00 +0000
Message-ID: <87157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87157
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgccjit is a special "language" frontend of gcc which can compile programs. It can be embedded and used as a library, similar to llvm.

This can be used to build gccemacs. For instance:
```
{ pkgs ? import <nixpkgs> {} }:
(pkgs.emacs.override { stdenv = pkgs.gcc9Stdenv; srcRepo = true; }).overrideAttrs (o: {
    src = pkgs.fetchgit {
      url = "https://git.savannah.gnu.org/git/emacs.git";
      rev = "766f4b96ee148adf8f4bbbf5fa4f1c47555d46de";
      sha256 = "sha256-3SJ431AsdurrDESo8HLElGhUzl0eyADIlit/PNV2FR4=";
    };
    LIBRARY_PATH = "${pkgs.lib.getLib pkgs.stdenv.cc.libc}/lib";
    patches = [];
    buildInputs = o.buildInputs or [] ++ [ pkgs.libgccjit ];
    makeFlags = o.makeFlags or [] ++ ["NATIVE_FAST_BOOT=1"];
    configureFlags = o.configureFlags or [] ++ ["--with-nativecomp"];
  })
```
which can be built with `nix-build`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87157
base-commit: a0c2484d0e650fc8597f3ca7be4bc49192426b3a
