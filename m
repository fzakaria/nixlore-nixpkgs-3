From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Mon, 18 Mar 2019 22:29:45 +0000
Message-ID: <57027.rc266667338@nixpkgs.nixlore.dev>
In-Reply-To: <57027.patch.ea541eec9a0b@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.patch.ea541eec9a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r266667338
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgtop/default.nix b/pkgs/development/libraries/libgtop/default.nix
> @@ -1,30 +1,34 @@
> [...]
> -  propagatedBuildInputs = [ glib ];
> -  nativeBuildInputs = [ pkgconfig gnome3.gnome-common libtool gtk-doc perl gettext gobject-introspection ];
> -
> -  preConfigure = ''
> -    ./autogen.sh
> -  '';
> +  propagatedBuildInputs = [
> +    glib

Why is it `propagated`?
