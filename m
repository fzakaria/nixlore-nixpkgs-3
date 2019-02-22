From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.geary: 0.12.4 -> 0.13.1
Date: Fri, 22 Feb 2019 17:41:46 +0000
Message-ID: <56165.rc259444493@nixpkgs.nixlore.dev>
In-Reply-To: <56165.rc259430063@nixpkgs.nixlore.dev>
References: <56165@nixpkgs.nixlore.dev> <56165.rc259430063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56165#discussion_r259444493
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/geary/default.nix b/pkgs/desktops/gnome-3/misc/geary/default.nix
> @@ -1,62 +1,56 @@
> [...]
> -    # Fix build with vala 0.40.12
> -    # See: https://gitlab.gnome.org/GNOME/vala/blob/0.40.12/NEWS#L22
> -    (fetchpatch {
> -      url = "https://gitlab.gnome.org/GNOME/geary/commit/088cb2c0aa35ad4b54ea5a0a2edaf0ff96c64b45.patch";
> -      sha256 = "0cnjmbd3snm8ggmprqa32f7i3w86gs3ylab9p5ffj921dcpvvlb2";
> -    })
> +  nativeBuildInputs = [
> +    desktop-file-utils gettext gobject-introspection itstool

This is a rare case https://gitlab.gnome.org/GNOME/geary/blob/master/meson.build#L63

We probably should do a treewide cleanup for that.
