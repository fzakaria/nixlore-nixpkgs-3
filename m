From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix virt-manager on non-gnome systems
Date: Fri, 12 Jul 2019 18:34:18 +0000
Message-ID: <64627.rc303101193@nixpkgs.nixlore.dev>
In-Reply-To: <64627.rc303007012@nixpkgs.nixlore.dev>
References: <64627@nixpkgs.nixlore.dev> <64627.rc303007012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64627#discussion_r303101193
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -25,7 +26,7 @@ python3Packages.buildPythonApplication rec {
>  
>    buildInputs = [
>      libvirt-glib vte dconf gtk-vnc gnome3.adwaita-icon-theme avahi
> -    gsettings-desktop-schemas libosinfo gtk3
> +    gsettings-desktop-schemas libosinfo gtk3 gtksourceview4 librsvg

Actually yes, it would make more sense to remove it and move `wrapGAppsHook` to `buildInputs` as it already propagates `librsvg`.
The problem is that virtmanager tries to update icon cache in the `setup.py`.
I'm not sure how to pass a flag to disable this behavior to `self.distribution` in the `setup.py`.

I can move `gtk3` to `nativeBuildInputs` to make it work, but first want to try doing this via the `setup.py` flag.
