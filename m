From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Thu, 14 Sep 2017 08:44:22 +0000
Message-ID: <247.c329415667@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-329415667
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://git.gnome.org/browse/devhelp/tree/README 

> When you build (or install) a GNOME library, it will build an
API reference for you and install it into:
>
>  $datadir/gtk-doc/html/$PACKAGE. 
>
>Along with the HTML files, a .devhelp and/or .devhelp2 index file is
>also generated automatically. Thus Devhelp can simply scan that folder
>for those index files and display the books they represent.

IIRC such documentation is usually separated out in a separate output $derivation.doc-somthing

That seems to be the case for `gnome3.glib`, but not eg. `gnome3.gnome_shell` and `gnome3.mutter`

It would be great if the `devdoc` output was available for all eligible gnome packages. 

Even better if `gnome3.devhelp` would find the available documentation - at least if run from a nix-shell with the devdoc outputs.
