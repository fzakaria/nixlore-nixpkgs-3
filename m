From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Wed, 29 Jul 2020 13:13:00 +0000
Message-ID: <75584.rc462286978@nixpkgs.nixlore.dev>
In-Reply-To: <75584.r455757379@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.r455757379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r462286978
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -75,6 +75,11 @@ let
>        inherit (self) runtimeShell;
>      };
>  
> +  pkgsLib = self: super: import ../pkgs-lib {

An overlay is unnecessary because the same could be achieved by putting `formats` in `all-packages.nix`.

Categorizing functions separately from packages is beyond the scope of this change. It can be discussed in a separate issue/pr, although I doubt its usefulness.
