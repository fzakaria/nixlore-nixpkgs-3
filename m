From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.11] repath-studio: 0.4.29 -> 0.4.31
Date: Wed, 16 Dec 2026 06:14:35 +0000
Message-ID: <602965.rc4941592139@nixpkgs.nixlore.dev>
In-Reply-To: <602965.rc4941571127@nixpkgs.nixlore.dev>
References: <602965@nixpkgs.nixlore.dev> <602965.rc4941571127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602965#discussion_r4941592139
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
> @@ -272,7 +258,44 @@ buildNpmPackage (finalAttrs: {
>  
>      updateScript = ./update.sh;
>      inherit jediSrc parsoSrc;
> -    tests = { inherit (nixosTests) repath-studio; };
> +    # chromium is unavailable on Darwin, and firefox/electron cannot run in the macOS nix sandbox
> +    ${if stdenv.hostPlatform.isLinux then "tests" else null} = {

This said, if we want to make the condition more robust, we can use: `lib.meta.availableOn stdenv.hostPlatform chromium`.
