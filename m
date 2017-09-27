From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding Clang to the buildInputs breaks G++/GCC linkage step
Date: Wed, 27 Sep 2017 22:04:54 +0000
Message-ID: <29877.c332669176@nixpkgs.nixlore.dev>
In-Reply-To: <29877@nixpkgs.nixlore.dev>
References: <29877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29877#issuecomment-332669176
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a one-file reproduce.

`clang-gcc.nix`:
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation rec {
  name = "clang_with_gcc_test";
  buildInputs = [ pkgs.clang ];

  src = pkgs.writeTextDir "test.cpp" "int main() {}";

  buildPhase = ''
    g++ test.cpp -o $out
  '';

  dontInstall = true;
}                                                                                     
```
Steps to reproduce:
```sh
nix-build clang-gcc.nix
```
