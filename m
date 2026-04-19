From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 10:44:53 +0000
Message-ID: <511229.rc3106697610@nixpkgs.nixlore.dev>
In-Reply-To: <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3106697610
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260419104453.T3XeqhEMoiBRHMkUnv_OqrYDkwFnJiPGkTWnIFbJpHA@z>

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -784,10 +788,21 @@ builtins.intersectAttrs super {
> [...]
> +  SDL = addBuildTool pkgs.buildPackages.SDL super.SDL;
> +  SDL-image = with pkgs.buildPackages; addBuildTools [ SDL SDL_image ] super.SDL-image;
> +  SDL-ttf =
> +    with pkgs.buildPackages;
> +    addBuildTool [
> +      SDL
> +      SDL_ttf
> +    ] super.SDL-ttf;

```suggestion
  SDL-ttf =
    addBuildTool [
      pkgs.SDL.dev
      pkgs.SDL_ttf.dev
    ] super.SDL-ttf;
```
