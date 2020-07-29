From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Wed, 29 Jul 2020 15:58:20 +0000
Message-ID: <75584.rc462409841@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc462286978@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc462286978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r462409841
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

Doesn't have to be just functions though, can be arbitrary values, and other functions like `fetchgit` wouldn't fit in a pkgs-lib. I guess it won't be a problem to just put `formats` in `all-packages.nix`, but imo having a separation between "things needed to create packages" and "things that just happen to depend on pkgs" would make sense. Could still introduce that in the future though
