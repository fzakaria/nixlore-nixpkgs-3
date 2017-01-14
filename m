From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 00:43:49 +0000
Message-ID: <21268.rc96100944@nixpkgs.nixlore.dev>
In-Reply-To: <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96100944
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -0,0 +1,76 @@
> [...]
> +lib: pkgs:
> +
> +let
> +  defaultBuildScope = pkgs.buildPackages // pkgs.buildPackages.xorg;
> +  # TODO(@Ericson2314): we shouldn't preclude run-time fetching by removing
> +  # these attributes. We should have a more general solution for selecting
> +  # whether `nativeDrv` or `crossDrv` is the default in `defaultScope`.
> +  pkgsWithoutFetchers = lib.filterAttrs (n: _: !lib.hasPrefix "fetch" n) pkgs;

`lib.hasPrefix "fetch"`<- scary!
