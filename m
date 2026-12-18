From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Fri, 18 Dec 2026 20:11:41 +0000
Message-ID: <511229.rc4982736109@nixpkgs.nixlore.dev>
In-Reply-To: <511229.rc3106698500@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.rc3106698500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r4982736109
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -784,10 +788,21 @@ builtins.intersectAttrs super {
> [...]
> +    ] super.SDL-ttf;
> +  SDL-mixer =
> +    with pkgs.buildPackages;
> +    addBuildTools [
> +      SDL
> +      SDL_mixer
> +    ] super.SDL-mixer;
> +  SDL-gfx = addBuildTool pkgs.buildPackages.SDL super.SDL-gfx;

Huh, fell through the cracks. Applied now
