From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fix gi vte haskell pkg
Date: Mon, 06 Aug 2018 17:20:34 +0000
Message-ID: <44529.rc207967790@nixpkgs.nixlore.dev>
In-Reply-To: <44529.rc207938512@nixpkgs.nixlore.dev>
References: <44529@nixpkgs.nixlore.dev> <44529.rc207938512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44529#discussion_r207967790
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -150,6 +150,7 @@ self: super: builtins.intersectAttrs super {
>  
>    # Add necessary reference to gtk3 package
>    gi-dbusmenugtk3 = addPkgconfigDepend super.gi-dbusmenugtk3 pkgs.gtk3;
> +  gi-vte = addPkgconfigDepend (super.gi-vte.override { vte = pkgs.gnome3.vte; }) pkgs.gnome3.gtk;

Would not it be better to add `vte-2.91` to https://github.com/NixOS/cabal2nix/blob/master/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs?
