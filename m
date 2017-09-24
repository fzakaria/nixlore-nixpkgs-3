From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numix-solarized-gtk-theme: init at 20160919
Date: Sun, 24 Sep 2017 13:43:22 +0000
Message-ID: <29712.rc140656809@nixpkgs.nixlore.dev>
In-Reply-To: <29712.patch.2ceb7ad9f99b@nixpkgs.nixlore.dev>
References: <29712@nixpkgs.nixlore.dev> <29712.patch.2ceb7ad9f99b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29712#discussion_r140656809
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/gtk3/numix-solarized-gtk-theme/default.nix b/pkgs/misc/themes/gtk3/numix-solarized-gtk-theme/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, sass, glib, gdk_pixbuf }:
> +
> +stdenv.mkDerivation rec {
> +  version = "20160919";
> +  name = "numix-solarized-gtk-theme-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Ferdi265/numix-solarized-gtk-theme/archive/${version}.tar.gz";

`fetchFromGitHub` since github tarballs can change their checksums.
