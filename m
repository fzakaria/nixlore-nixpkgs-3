From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override the default compiler
Date: Mon, 23 May 2022 12:24:02 +0000
Message-ID: <38552.c1134608244@nixpkgs.nixlore.dev>
In-Reply-To: <38552@nixpkgs.nixlore.dev>
References: <38552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38552#issuecomment-1134608244
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `boost.override { inherit stdenv; }`

works with
```nix
{ lib
, gcc8Stdenv
, boost
}:

let
  # https://nixos.wiki/wiki/C#Use_a_different_compiler_version
  stdenv = gcc8Stdenv;
  #stdenv = gcc49Stdenv;
in

stdenv.mkDerivation rec {
  buildInputs = [
    (boost.override { inherit stdenv; })
  ];
```
with `boost` i get the `undefined reference` error

> `[ 12%] Linking CXX executable ../../../bin/CxxGrammarMetaProgram`
> ```/nix/store/m2vh2ny7bqpwij1gpmvl5gxj7y4dgr4f-binutils-2.38/bin/ld: /nix/store/lzyg8z14lvg46ic70ncxbmwjrdc9xyq0-boost-1.77.0/lib/libboost_program_options.so.1.77.0: undefined reference to `std::__throw_bad_array_new_length()@GLIBCXX_3.4.29'```
> ```/nix/store/m2vh2ny7bqpwij1gpmvl5gxj7y4dgr4f-binutils-2.38/bin/ld: /nix/store/lzyg8z14lvg46ic70ncxbmwjrdc9xyq0-boost-1.77.0/lib/libboost_wave.so.1.77.0: undefined reference to `std::__cxx11::basic_stringstream<char, std::char_traits<char>, std::allocator<char> >::basic_stringstream()@GLIBCXX_3.4.26'```
