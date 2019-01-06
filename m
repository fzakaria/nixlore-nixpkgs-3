From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing symbols to cpp template instantiation
Date: Sun, 06 Jan 2019 14:46:29 +0000
Message-ID: <28896.c451747019@nixpkgs.nixlore.dev>
In-Reply-To: <28896@nixpkgs.nixlore.dev>
References: <28896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28896#issuecomment-451747019
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem still occurs within a normal package derivation.
First I fixed the test which now succeeds:
```
let
  nixpkgsRev = "c485a491dba401276b39c0d0a0380e834c8fca90";
  nixpkgs = builtins.fetchTarball "github.com/NixOS/nixpkgs/archive/${nixpkgsRev}.tar.gz";
  pkgs = import nixpkgs {};

  file = pkgs.writeText "test.cpp" ''
    template <typename T>
    int foo15372(int value)
    {
        return value;
    }
    void test15372b()
    {
        int t = foo15372<int>(1);
    }
  '';
in
  pkgs.runCommand "compile" {} ''
    mkdir $out
    cd $out
    pwd
    echo ${file}
    ${pkgs.gcc}/bin/gcc -c ${file} -o $out/test.o
    ${pkgs.binutils-unwrapped}/bin/readelf -sW $out/test.o | grep foo15372
  ''

```
Then I realized that the problem still occurs when the same file gets compiled with the same command like this (being in a checked out nixpkgs dir above c485a491dba401276b39c0d0a0380e834c8fca90):

nix-shell -A hello --pure
gcc -c /nix/store/qn9sz3dfbxyvbxvfdzpk16dil9ird1jb-test.cpp -o /tmp/cppb.cpp.o
readelf -sW /tmp/cppb.cpp.o | grep foo15372

But using

nix-shell -A gcc --pure

solves the problem.
What is going on here? stdenv gcc seems to have problems though it is the same package in every case.
