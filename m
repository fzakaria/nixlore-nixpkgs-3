From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracker-miners: switch to meson, some tweaks
Date: Thu, 26 Apr 2018 10:17:42 +0000
Message-ID: <39534.rc184339131@nixpkgs.nixlore.dev>
In-Reply-To: <39534.patch.728013ad6844@nixpkgs.nixlore.dev>
References: <39534@nixpkgs.nixlore.dev> <39534.patch.728013ad6844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39534#discussion_r184339131
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/tracker-miners/default.nix b/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
> @@ -24,18 +20,55 @@ in stdenv.mkDerivation rec {
> [...]
> -  # TODO: add libgrss, libenca, libosinfo
> -  buildInputs = [
> -    bzip2 evolution-data-server exempi flac giflib glib gnome3.totem-pl-parser
> -    gnome3.tracker gst_all_1.gst-plugins-base gst_all_1.gstreamer icu
> -    json-glib libcue libexif libgsf libiptcdata libjpeg libpng libseccomp libsoup
> -    libtiff libuuid libvorbis libxml2 poppler taglib upower gexiv2
> +  mesonFlags = [
> +    "-Ddbus_services=share/dbus-1/services"

This seems to produce dangling symlinks in `share/tracker/miners/`. We really need https://github.com/NixOS/nixpkgs/pull/37693 and `${placeholder "out"}`. For now, we could use the horrendous

```nix
  preConfigure = ''
    mesonFlagsArray+("-Ddbus_services=$out/share/dbus-1/services")
  '';
```
