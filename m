From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fix gi vte haskell pkg
Date: Mon, 06 Aug 2018 15:42:13 +0000
Message-ID: <44529.rc207938512@nixpkgs.nixlore.dev>
In-Reply-To: <44529.r143650316@nixpkgs.nixlore.dev>
References: <44529@nixpkgs.nixlore.dev> <44529.r143650316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44529#discussion_r207938512
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -150,6 +150,7 @@ self: super: builtins.intersectAttrs super {
>  
>    # Add necessary reference to gtk3 package
>    gi-dbusmenugtk3 = addPkgconfigDepend super.gi-dbusmenugtk3 pkgs.gtk3;
> +  gi-vte = addPkgconfigDepend (super.gi-vte.override { vte = pkgs.gnome3.vte; }) pkgs.gnome3.gtk;

If you pass the gnome3 version of `vte` as an argument, then the call to `addPkgconfigDepend` is redundant because  `vte` already *is* listed as a dependency. So the inner override should be enough here.
