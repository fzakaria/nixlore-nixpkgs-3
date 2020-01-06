From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DMD (DRuntime & Phobos) as lib
Date: Mon, 06 Jan 2020 16:20:02 +0000
Message-ID: <72604.c571203446@nixpkgs.nixlore.dev>
In-Reply-To: <72604@nixpkgs.nixlore.dev>
References: <72604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72604#issuecomment-571203446
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any experiences with cabal or Haskell so I don't really see what's going on in your example.
Could you please try to make a smaller example to pin down the problem?

I thought of something like this for shell.nix:
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

stdenv.mkDerivation {
  name = "dmd-compile";

  buildInputs = [ dmd ];

  shellHook = ''
    tmpdir=/tmp/compile_test
    echo tmpdir: $tmpdir
    mkdir -p $tmpdir
    cd $tmpdir
    echo '
      import std.stdio;
      void main() {
        writeln("works");
      }
    ' > test.d

    dmd test.d
    ./test
    rm -rf $tmpdir
    exit
  '';
}
```
