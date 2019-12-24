From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Tue, 24 Dec 2019 18:15:26 +0000
Message-ID: <76349.rc361209672@nixpkgs.nixlore.dev>
In-Reply-To: <76349.rc361070937@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.rc361070937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r361209672
X-GitHub-Login: Ericson2314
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

The shell is run on the build platform, but `ghcEnv` will produce binaries for the host platform.
