From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Tue, 24 Dec 2019 05:44:25 +0000
Message-ID: <76349.rc361070937@nixpkgs.nixlore.dev>
In-Reply-To: <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r361070937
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

As far as I understand, if we're cross compiling, this shell derivation is meant to be run on the host system.

In that case, doesn't it make more sense to pull `glibcLocales` from normal `pkgs` instead of `buildPackages`?
