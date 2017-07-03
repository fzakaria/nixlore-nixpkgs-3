From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages.protobuf3_2 build is failing
Date: Mon, 03 Jul 2017 17:02:29 +0000
Message-ID: <27016.c312694930@nixpkgs.nixlore.dev>
In-Reply-To: <27016@nixpkgs.nixlore.dev>
References: <27016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27016#issuecomment-312694930
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None that I'm aware of. How can I be sure? I tried building this and it still fails:
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  src = pkgs.fetchFromGitHub {
    owner  = "nixos";
    repo   = "nixpkgs";
    rev    = "57f394572d2236c77f99aa48d98e62a4362d510c";
    sha256 = "0sxbcay5a8ccs3ldwcmhzb8nvlfmy1nmga0rk2i1nmz63k58fqm1";
  };
  nixpkgs = import src { };
in
  nixpkgs.python2Packages.protobuf3_2
```
