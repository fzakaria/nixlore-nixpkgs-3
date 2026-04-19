From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 10:44:26 +0000
Message-ID: <511229.rc3106697056@nixpkgs.nixlore.dev>
In-Reply-To: <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3106697056
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260419104426.OGzs7HBSBluzQdQr4VTiErCrDmVWZX3wIi3XocojMsI@z>

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -784,10 +788,21 @@ builtins.intersectAttrs super {
> [...]
>    libjwt-typed = addExtraLibrary pkgs.libjwt super.libjwt-typed;
>    miniball = addExtraLibrary pkgs.miniball super.miniball;
> -  SDL-image = addExtraLibrary pkgs.SDL super.SDL-image;
> -  SDL-ttf = addExtraLibrary pkgs.SDL super.SDL-ttf;
> -  SDL-mixer = addExtraLibrary pkgs.SDL super.SDL-mixer;
> -  SDL-gfx = addExtraLibrary pkgs.SDL super.SDL-gfx;
> +  SDL = addBuildTool pkgs.buildPackages.SDL super.SDL;
> +  SDL-image = with pkgs.buildPackages; addBuildTools [ SDL SDL_image ] super.SDL-image;

```suggestion
  SDL-image = addBuildTools [ pkgs.SDL.dev pkgs.SDL_image.dev ] super.SDL-image;
```
