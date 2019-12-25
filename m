From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Wed, 25 Dec 2019 02:48:27 +0000
Message-ID: <76349.rc361245024@nixpkgs.nixlore.dev>
In-Reply-To: <76349.rc361070937@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.rc361070937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r361245024
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -477,13 +516,47 @@ stdenv.mkDerivation ({
> [...]
> +          mkDrvArgs.nativeBuildInputs or [];
> +        buildInputs =
> +          otherBuildInputsSystem ++
> +          mkDrvArgs.buildInputs or [];
> +        phases = ["installPhase"];
> +        installPhase = "echo $nativeBuildInputs $buildInputs > $out";
> +        LANG = "en_US.UTF-8";
> +        LOCALE_ARCHIVE = stdenv.lib.optionalString (stdenv.hostPlatform.libc == "glibc") "${buildPackages.glibcLocales}/lib/locale/locale-archive";

I thought about this a little bit more, and I realized my mistake here.

The shell created by `shellFor` or `env` is the shell that contains the cross-compiling GHC.  So, for instance, it would run on x86_64 but compile for amd.

It makes sense that the `glibcLocales` need to be pulled from `buildPackages`.
