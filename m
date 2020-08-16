From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Sun, 16 Aug 2020 08:32:24 +0000
Message-ID: <82743.c674498180@nixpkgs.nixlore.dev>
In-Reply-To: <82743@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#issuecomment-674498180
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam I can't find a declaration for `localSystem` in nix-darwin, so the error message seems to be correct. Grepping only reveals the usage site you linked but no declaration.
The file analogous to Nixpkgs where I would expect it to be defined is https://github.com/LnL7/nix-darwin/blob/master/modules/nix/nixpkgs.nix
I don't think nix-darwin needs that option, so I've created a PR for the simple solution https://github.com/LnL7/nix-darwin/pull/216

NixOS-specific rant:
If a module needs access to cross-compilation info, it should generally be taken from `pkgs` directly; either `pkgs.stdenv.hostPlatform`, which is the what the eventual machine runs or if you really do need to care about where the config is built: `pkgs.stdenv.buildPlatform`. Generally you care about `pkgs.stdenv.hostPlatform` which can not be assumed to be equivalent to `config.nixpkgs.localSystem` because of `config.nixpkgs.crossSystem`. `local` and `cross` only make sense in the context of `nixos-rebuild --target-host`, which uses incompatible terminology...
