From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 10:44:03 +0000
Message-ID: <511229.rc3106696663@nixpkgs.nixlore.dev>
In-Reply-To: <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3106696663
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260419104403.JmIN_T0CxQl9TjI70W_W4LnkDMQ7HSBwkXFgSQKSg80@z>

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -784,10 +788,21 @@ builtins.intersectAttrs super {
>    # The cabal files for these libraries do not list the required system dependencies.
>    libjwt-typed = addExtraLibrary pkgs.libjwt super.libjwt-typed;
>    miniball = addExtraLibrary pkgs.miniball super.miniball;
> -  SDL-image = addExtraLibrary pkgs.SDL super.SDL-image;
> -  SDL-ttf = addExtraLibrary pkgs.SDL super.SDL-ttf;
> -  SDL-mixer = addExtraLibrary pkgs.SDL super.SDL-mixer;
> -  SDL-gfx = addExtraLibrary pkgs.SDL super.SDL-gfx;
> +  SDL = addBuildTool pkgs.buildPackages.SDL super.SDL;

Also here, `SDL_config` needs to come from the package we link against.

```suggestion
  SDL = addBuildTool pkgs.SDL.dev super.SDL;
```
