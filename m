From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Fix taffybar
Date: Thu, 31 May 2018 11:06:10 +0000
Message-ID: <40186.rc192063320@nixpkgs.nixlore.dev>
In-Reply-To: <40186.rc187136169@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev> <40186.rc187136169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186#discussion_r192063320
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -144,6 +144,9 @@ self: super: builtins.intersectAttrs super {
>    gtk = disableHardening (addPkgconfigDepend (addBuildTool super.gtk self.gtk2hs-buildtools) pkgs.gtk2) ["fortify"];
>    gtksourceview2 = addPkgconfigDepend super.gtksourceview2 pkgs.gtk2;
>    gtk-traymanager = addPkgconfigDepend super.gtk-traymanager pkgs.gtk3;
> +  gi-gdkx11 = addPkgconfigDepend super.gi-gdkx11 pkgs.gtk3;
> +  gi-dbusmenu = super.gi-dbusmenu.override { dbusmenu-glib = pkgs.libdbusmenu-glib; };
> +  gi-dbusmenugtk3 = super.gi-dbusmenugtk3.override { dbusmenu-gtk3 = pkgs.libdbusmenu-gtk3; };

I think https://github.com/NixOS/cabal2nix/pull/353 is also needed, unless upstream is an even better place.
