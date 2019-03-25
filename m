From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evince: enable all backends
Date: Mon, 25 Mar 2019 20:40:58 +0000
Message-ID: <58277.rc268841380@nixpkgs.nixlore.dev>
In-Reply-To: <58277.patch.e0a90a5fc182@nixpkgs.nixlore.dev>
References: <58277@nixpkgs.nixlore.dev> <58277.patch.e0a90a5fc182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58277#discussion_r268841380
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/evince/default.nix b/pkgs/desktops/gnome-3/core/evince/default.nix
> @@ -66,13 +84,30 @@ stdenv.mkDerivation rec {
> [...]
> +    ++ stdenv.lib.optionals supportMultimedia (with gst_all_1; [
> +      gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav ]);
>  
> -  configureFlags = [
> -    "--disable-nautilus" # Do not build nautilus plugin
> -    "--enable-introspection"
> -    (if supportXPS then "--enable-xps" else "--disable-xps")
> +  mesonFlags = [

Noticed that there's systemd user services.
Maybe we should enable those.
