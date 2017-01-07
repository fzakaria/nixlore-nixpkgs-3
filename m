From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Darwin gtk2/pygtk quartz backend
Date: Sat, 07 Jan 2017 16:46:07 +0000
Message-ID: <21382.rc95061408@nixpkgs.nixlore.dev>
In-Reply-To: <21382.rc94875229@nixpkgs.nixlore.dev>
References: <21382@nixpkgs.nixlore.dev> <21382.rc94875229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21382#discussion_r95061408
X-GitHub-Login: johbo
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

Thanks for the hint, was not yet aware of it. I'll try to use it for both patches.
