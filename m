From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 17:47:28 +0000
Message-ID: <46453.rc218164143@nixpkgs.nixlore.dev>
In-Reply-To: <46453.patch.51267d3982dd@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.patch.51267d3982dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218164143
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -257,20 +261,46 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
> +        name = "interactive-${pkgs.lib.concatMapStringsSep "-" (p: p.name) selected}-environment";
> +
>          buildInputs = systemInputs ++ mkDrvArgs.buildInputs or [];
> +        nativeBuildInputs = [ ghcEnv ] ++ nativeBuildInputs ++ mkDrvArgs.nativeBuildInputs or [];
>          phases = ["installPhase"];
>          installPhase = "echo $nativeBuildInputs $buildInputs > $out";
> +        LANG = "en_US.UTF-8";
> +        LOCALE_ARCHIVE = pkgs.lib.optionalString (stdenv.hostPlatform.libc == "glibc") "${buildPackages.glibcLocales}/lib/locale/locale-archive";

Should these be here? I think they're only desirable with `nix-shell --pure`?
