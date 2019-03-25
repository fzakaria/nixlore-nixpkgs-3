From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Mon, 25 Mar 2019 18:26:52 +0000
Message-ID: <57027.rc268790493@nixpkgs.nixlore.dev>
In-Reply-To: <57027.rc268786674@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.rc268786674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r268790493
X-GitHub-Login: jtojnar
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

It is still unstable, though.
