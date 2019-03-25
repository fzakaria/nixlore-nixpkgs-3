From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Mon, 25 Mar 2019 18:18:01 +0000
Message-ID: <57027.rc268786674@nixpkgs.nixlore.dev>
In-Reply-To: <57027.patch.f95d5f08cf9a@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.patch.f95d5f08cf9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r268786674
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib-networking/default.nix b/pkgs/development/libraries/glib-networking/default.nix
> @@ -28,6 +28,11 @@ stdenv.mkDerivation rec {
>    ];
>    propagatedBuildInputs = [ glib gnutls p11-kit libproxy gsettings-desktop-schemas ];
>  
> +  mesonFlags = [
> +    # Default auto detection doesn't work
> +    "-Dgnutls=enabled"

So, we might want `-Dgnutls=disabled` and  `-Dopenssl=enabled`, that should apparently fix the telepathy-idle cpu issue: https://gitlab.gnome.org/GNOME/glib-networking/issues/69
