From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages.protobuf3_2 build is failing
Date: Fri, 07 Jul 2017 07:34:58 +0000
Message-ID: <27016.c313609958@nixpkgs.nixlore.dev>
In-Reply-To: <27016@nixpkgs.nixlore.dev>
References: <27016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27016#issuecomment-313609958
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ pkgs ? import <nixpkgs> {} }:

let
  src = pkgs.fetchFromGitHub {
    owner  = "nixos";
    repo   = "nixpkgs";
    rev    = "57f394572d2236c77f99aa48d98e62a4362d510c";
    sha256 = "0sxbcay5a8ccs3ldwcmhzb8nvlfmy1nmga0rk2i1nmz63k58fqm1";
  };
  nixpkgs = import src {config={}; };
in
  nixpkgs.python2Packages.protobuf3_2
```
I made one change: explicitly setting an empty config.
