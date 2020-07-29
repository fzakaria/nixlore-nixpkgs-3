From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Wed, 29 Jul 2020 17:32:23 +0000
Message-ID: <75584.rc462468656@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc462286978@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc462286978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r462468656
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

Looks like my view of the PR was outdated (maybe caused by the current service disruption?) anyway, thanks for removing the overlay. Currently `build-support` has the role of `pkgs-lib` so you may want to move the files to `build-support/formats`. I don't really like that name either so I'm going to leave this change up to you to decide.
