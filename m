From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build all derivations on Linux, unless specified otherwise
Date: Sun, 30 Oct 2016 10:00:41 +0000
Message-ID: <19990.rc85656598@nixpkgs.nixlore.dev>
In-Reply-To: <19990.patch.5c750e49404b@nixpkgs.nixlore.dev>
References: <19990@nixpkgs.nixlore.dev> <19990.patch.5c750e49404b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19990#discussion_r85656598
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
> @@ -85,7 +85,7 @@ rec {
>    packagePlatforms = mapAttrs (name: value:
>      let res = builtins.tryEval (
>        if isDerivation value then
> -        value.meta.hydraPlatforms or (value.meta.platforms or [])
> +        value.meta.hydraPlatforms or (value.meta.platforms or [ platforms.linux ])

Isn't `platforms.linux` already a list? Why the extra `[]` around?
