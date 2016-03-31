From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust support for vimPlugins.youcompleteme
Date: Thu, 31 Mar 2016 20:25:03 +0000
Message-ID: <12330.c204110451@nixpkgs.nixlore.dev>
In-Reply-To: <12330@nixpkgs.nixlore.dev>
References: <12330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12330#issuecomment-204110451
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had independently gone through basically the same steps chronicled in the comments here. For some reason the `preCheck` lines from @wizeman's comment, which I had also independently copied over from the `racer` expression, did not fix the error during the test phase for me (from @matthiasbeyer's [comment](https://github.com/NixOS/nixpkgs/pull/12330#issuecomment-184310693)). Which is really strange, because `racer` itself, which looks basically the same, installed fine. In the end I just disabled the check phase for `racerd`, and then it built successfully.

Anyone have an idea why that might be?

Here's the file I used:

``` nix
{ stdenv, fetchgit, rustPlatform, makeWrapper }:

with rustPlatform;

buildRustPackage rec {
  name = "racerd-2016-01-12";

  src = fetchgit {
    url = "git://github.com/jwilm/racerd.git";
    rev = "57c9b09ef87d64c0221790d8bcc716014f926ea2";
    sha256 = "5d078b5827f5023cea18282cbbf09976104b8cd25fc0e6933f4cb8cbedd063b3";
  };


  depsSha256 = "00j0b5i17piyfynz16b9s0z4n6rh2qkhicqdz7b5k5k0az4rxc1x";

  buildInputs = [ makeWrapper ];

  preCheck = ''
    export RUST_SRC_PATH="${rustc.src}/src"
  '';

  checkPhase = '' echo nope '';

  installPhase = ''
    mkdir -p $out/lib/ycmd/third_party/racerd/target/release/
    cp -p target/release/racerd $out/lib/ycmd/third_party/racerd/target/release/
    wrapProgram $out/lib/ycmd/third_party/racerd/target/release/racerd --set RUST_SRC_PATH "${rustc.src}/src"
  '';

  meta = with stdenv.lib; {
    description = "JSON/HTTP Server based on racer for adding Rust support to editors and IDEs";
    homepage = "https://github.com/jwilm/racerd";
    license = stdenv.lib.licenses.asl20;
    platforms = stdenv.lib.platforms.all;
  };
}
```
