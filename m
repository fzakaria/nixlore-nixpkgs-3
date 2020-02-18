From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Tue, 18 Feb 2020 01:31:19 +0000
Message-ID: <80379.c587231983@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-587231983
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst Here's a simple expression you can put in your nixpkgs checkout (say `mypkgs.nix`), which you can then `nix-build mypkgs.nix` to build all top-level packages with you as a maintainer (adjust the maintainer there to yourself):
```nix
{ pkgs ? import ./. {}
, maintainer ? "infinisil"
}: with pkgs.lib;
filterAttrs (name: value:
 (builtins.tryEval value).success &&
 elem maintainers.${maintainer} (value.meta.maintainers or [])
) pkgs
```
Or `nix-build mypkgs.nix -A <TAB>` to see and build individual ones
