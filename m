From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Darwin gtk2/pygtk quartz backend
Date: Thu, 05 Jan 2017 23:33:40 +0000
Message-ID: <21382.rc94875229@nixpkgs.nixlore.dev>
In-Reply-To: <21382.patch.f025d2c1898a@nixpkgs.nixlore.dev>
References: <21382@nixpkgs.nixlore.dev> <21382.patch.f025d2c1898a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21382#discussion_r94875229
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix b/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix
> @@ -9,6 +12,21 @@ stdenv.mkDerivation rec {
>      url = "mirror://gnome/sources/gtksourceview/2.10/${name}.tar.bz2";
>      sha256 = "c585773743b1df8a04b1be7f7d90eecdf22681490d6810be54c81a7ae152191e";
>    };
> -  buildInputs = [pkgconfig atk cairo glib gtk pango libxml2Python perl intltool
> -    gettext];
> +
> +  patches = optionals stdenv.isDarwin [
> +    ./0001-Change-IgeMacIntegration-to-GtkOSXApplication.patch

Can you use fetchpatch for these?
