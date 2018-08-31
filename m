From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: fix plugins
Date: Fri, 31 Aug 2018 12:12:22 +0000
Message-ID: <45687.rc214333323@nixpkgs.nixlore.dev>
In-Reply-To: <45687.rc213182201@nixpkgs.nixlore.dev>
References: <45687@nixpkgs.nixlore.dev> <45687.rc213182201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45687#discussion_r214333323
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navit/default.nix b/pkgs/applications/misc/navit/default.nix
> @@ -68,10 +68,10 @@ stdenv.mkDerivation rec {
>    '';
>  
>    # TODO: fix upstream?
> +  libPath = stdenv.lib.makeLibraryPath ([ stdenv.cc.libc ] ++ buildInputs );

Oki, seems good on paper, but just doesn't work.

genesis@genlaptop:/nix/store/y27wr1g1hw6jxbrc13s1jxh52a9mk6xw-navit-0.5.2/lib]$ for f in $(find -iname "*.so"); do echo $f &&  ldd -v $f | grep not  ; done
./navit/font/libfont_freetype.so
./navit/graphics/libgraphics_gtk_drawing_area.so
        libcairo.so.2 => not found
./navit/graphics/libgraphics_opengl.so
./navit/graphics/libgraphics_sdl.so
./navit/graphics/libgraphics_null.so
./navit/gui/libgui_gtk.so
./navit/gui/libgui_internal.so
./navit/binding/libbinding_dbus.so
        libglib-2.0.so.0 => not found
./navit/binding/libbinding_python.so
./navit/speech/libspeech_dbus.so
        libglib-2.0.so.0 => not found
./navit/speech/libspeech_cmdline.so
./navit/vehicle/libvehicle_gpsd_dbus.so
        libglib-2.0.so.0 => not found
./navit/vehicle/libvehicle_demo.so
./navit/vehicle/libvehicle_file.so
./navit/vehicle/libvehicle_pipe.so
./navit/vehicle/libvehicle_serial.so
./navit/vehicle/libvehicle_socket.so
./navit/osd/libosd_core.so
./navit/map/libmap_binfile.so
./navit/map/libmap_filter.so
./navit/map/libmap_mg.so
./navit/map/libmap_shapefile.so
./navit/map/libmap_textfile.so
./navit/map/libmap_csv.so
