From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Wed, 29 Jul 2020 17:24:39 +0000
Message-ID: <75584.rc462464037@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc462286978@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc462286978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r462464037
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

All of `formats`, `fetchgit`, `dockerTools` depend on Nixpkgs, take arguments, produce derivations, are maintained and released in the same way. What makes `formats` so architecturally different that it needs to be treated differently?

> imo having a separation between "things needed to create packages" and "things that just happen to depend on pkgs" would make sense. Could still introduce that in the future though

If only one attribute is separate it doesn't make sense though. For it to make sense it must be applied to the whole of Nixpkgs and it must have practical benefits. The prior can be done in the future and I'm skeptical about the benefits, but would love to be proven wrong in that same future.

For now please follow the example of, say, `dockerTools`.
