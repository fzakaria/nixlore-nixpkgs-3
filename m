From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Fix taffybar
Date: Wed, 09 May 2018 18:35:04 +0000
Message-ID: <40186.rc187135725@nixpkgs.nixlore.dev>
In-Reply-To: <40186.patch.8ea0e0c7cd6c@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev> <40186.patch.8ea0e0c7cd6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186#discussion_r187135725
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -144,6 +144,9 @@ self: super: builtins.intersectAttrs super {
>    gtk = disableHardening (addPkgconfigDepend (addBuildTool super.gtk self.gtk2hs-buildtools) pkgs.gtk2) ["fortify"];
>    gtksourceview2 = addPkgconfigDepend super.gtksourceview2 pkgs.gtk2;
>    gtk-traymanager = addPkgconfigDepend super.gtk-traymanager pkgs.gtk3;
> +  gi-gdkx11 = addPkgconfigDepend super.gi-gdkx11 pkgs.gtk3;

I believe that this override is no longer necessary due to https://github.com/NixOS/cabal2nix/commit/2923434f8d94be6943c8a7ecf2f7a1df5f3dcdc7. `gi-gdkx11` compiles fine in `haskell-updates` without this override.
