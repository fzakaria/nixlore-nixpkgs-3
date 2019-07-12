From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix virt-manager on non-gnome systems
Date: Fri, 12 Jul 2019 19:43:15 +0000
Message-ID: <64627.rc303123874@nixpkgs.nixlore.dev>
In-Reply-To: <64627.rc303007012@nixpkgs.nixlore.dev>
References: <64627@nixpkgs.nixlore.dev> <64627.rc303007012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64627#discussion_r303123874
X-GitHub-Login: worldofpeace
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

Sounds good to me @aske, I noticed that shortly after commenting this.
