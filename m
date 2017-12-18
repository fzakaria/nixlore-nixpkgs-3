From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Mon, 18 Dec 2017 19:49:59 +0000
Message-ID: <32516.c352538583@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-352538583
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixmatus Ok. Packaging of that `connect.mainnetWallet` wasn't as simple because `release.nix` fixes nixpkgs version. Gotta look some other time or if someone more familiar with Cardano and nixpkgs can do the packaging, that'd be great too.

EDIT: I just quickly tried something like this but it didn't work because the args to `release.nix` are incorrect but even if I fixed those, `release.nix` would use a fixed nixpkgs version which is not ok. Maybe need to first patch `release.nix` to use `<nixpkgs>` instead or take `pkgs` as an argument.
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
  (import "${source}/release.nix") {
    inherit pkgs config gitrev;
  }
).connect.mainnetWallet
```
