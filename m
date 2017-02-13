From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] cairocffi: 0.7.2 -> 0.8.0
Date: Mon, 13 Feb 2017 03:00:00 +0000
Message-ID: <22693.rc100717785@nixpkgs.nixlore.dev>
In-Reply-To: <22693.patch.1bf49230a21b@nixpkgs.nixlore.dev>
References: <22693@nixpkgs.nixlore.dev> <22693.patch.1bf49230a21b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22693#discussion_r100717785
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3468,11 +3463,16 @@ in {
>        substituteInPlace cairocffi/__init__.py --subst-var-by cairo ${pkgs.cairo.out}
>        substituteInPlace cairocffi/__init__.py --subst-var-by glib ${pkgs.glib.out}
>        substituteInPlace cairocffi/__init__.py --subst-var-by gdk_pixbuf ${pkgs.gdk_pixbuf.out}
> -    '';
> +    '' + optionalString (stdenv.isDarwin) ''

I would like to know if there is a better way to do this.
