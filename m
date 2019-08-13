From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libwnck3:_3.30.0_=E2=86=92_3.32.0?=
Date: Tue, 13 Aug 2019 21:04:25 +0000
Message-ID: <66586.rc313611908@nixpkgs.nixlore.dev>
In-Reply-To: <66586.patch.3e47ef979017@nixpkgs.nixlore.dev>
References: <66586@nixpkgs.nixlore.dev> <66586.patch.3e47ef979017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66586#discussion_r313611908
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwnck/3.x.nix b/pkgs/development/libraries/libwnck/3.x.nix
> @@ -1,31 +1,72 @@
> [...]
> +    gobject-introspection
> +    gtk-doc
> +    docbook_xsl
> +    docbook_xml_dtd_412
> +  ];
>  
> -  configureFlags = [ "--enable-introspection" ];
> +  buildInputs = [

oop, really quick.

I see `pango cairo` in `Requires.private` so it probably should be here formally
