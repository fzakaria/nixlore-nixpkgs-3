From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Sun, 17 Dec 2017 10:49:42 +0000
Message-ID: <32516.c352246915@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-352246915
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm quite lost with this whole Cardano stuff because I haven't used it at all and it seems to consist of a bunch of pieces whose purpose I don't know. Anyway, I guessed that `cardano-sl` is something quite essential. I wrote the following derivation for it, perhaps this is a good place to ask for comments about it:

```
{lib, pkgs, stdenv, config, ...}:

let
  pname = "cardano-sl";
  version = "1.0.3";
  gitrev = "v${version}";
  source = pkgs.srcOnly {
    stdenv = stdenv;
    name = "${pname}-${version}";
    src = pkgs.fetchFromGitHub {
      owner = "input-output-hk";
      repo = pname;
      rev = gitrev;
      sha256 = "1z2yjkm0qwhf588qnxcbz2d5mxvhqdxawwl8dczfnl47rb48jm52";
    };
  };
in (
  (import "${source}/default.nix") {
    inherit pkgs config gitrev;
  }
).cardano-sl
```

This builds `cardano-node-simple` executable. There's also `cardano-node` in `cardano-sl-wallet`, not sure if I should've built that instead.

I could make a pull request about that if you think it's ok and useful. Not sure what else I need to get some kind of working wallet (possibility to at least receive and maybe send Ada).
