From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Wed, 29 Jul 2020 17:47:49 +0000
Message-ID: <75584.rc462478130@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc462286978@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc462286978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r462478130
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -75,6 +75,11 @@ let
>        inherit (self) runtimeShell;
>      };
>  
> +  pkgsLib = self: super: import ../pkgs-lib {

The difference between e.g. `fetchgit` and `formats.json` is that `fetchgit` is needed for building many of the `pkgs.*` derivations, whereas `formats.json` doesn't have any use for any `pkgs.*`. Instead `formats` are mostly just useful for NixOS modules (really, the module system in general, so it wouldn't fit in `nixos/lib`)

This is also why I don't think `build-support` would make sense, because `formats.json` doesn't support any package building.
