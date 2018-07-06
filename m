From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgrest broken
Date: Fri, 06 Jul 2018 09:15:19 +0000
Message-ID: <37442.c402977696@nixpkgs.nixlore.dev>
In-Reply-To: <37442@nixpkgs.nixlore.dev>
References: <37442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37442#issuecomment-402977696
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent about 3 hours trying to build postgrest 0.4.4.0 using the latest nixpkgs and failed. It's thoroughly incompatible with current cabal/hackage, and it's not in stackage.
I decided to wait for 0.5.0.0 to come out on hackage.
In the mean time I build postgrest from an old version of nixpkgs, by `nixpkgs-pinned.nix` containing something like:
```
{ pkgs ? import <nixpkgs> {}, ...} :
let
  pinned_pkgs_path = pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "3fe7cddc304abb86e61a750a4f807270c7ca7825";
    sha256 = "13z9whcylsr76z3npc8v8hxalli6jz9h3jv5z4b97cli1kp9y04k";
  };
in
  import pinned_pkgs_path {}
```
with an appropriate rev from nixpkgs-channels 17.03 or 17.09, and using it like
```
(import ./nixpkgs-pinned.nix {}).haskellPackages.postgrest
```
