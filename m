From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RuneScape NXT Client (runescape-launcher)
Date: Tue, 24 Oct 2017 17:05:42 +0000
Message-ID: <30582.c339061893@nixpkgs.nixlore.dev>
In-Reply-To: <30582@nixpkgs.nixlore.dev>
References: <30582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30582#issuecomment-339061893
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated it to:
```nix
{ pkgs ? import <nixpkgs> {} }:
let
  version = "2.2.4";
  env = pkgs.buildEnv {
    name = "runscape-env";
    paths = with pkgs; [
      /* required by launcher executable */
      xorg.libSM xorg.libXxf86vm libpng12 xorg.libX11
      webkitgtk glib.out pango.out cairo.out gdk_pixbuf
      stdenv.cc.cc.lib glib_networking.out curl.out gtk2 expat

      /* required by library additionaly downloaded by launcher - $HOME/Jagex/launcher/librs2client.so */
      SDL2 zlib mesa glew110 mesa_drivers
    ];
  };
in
pkgs.stdenv.mkDerivation rec {
  name = "runescape-launcher-${version}";

  src = pkgs.fetchurl {
    url = "https://content.runescape.com/downloads/ubuntu/pool/non-free/r/runescape-launcher/runescape-launcher_${version}_amd64.deb";
    sha256 = "0yab34widf3j4s6lhn6w1q76kihrbyphmr4ifkkawg10csd0n17l";
  };

  dontPatchELF = true;
  dontStrip    = true;

  nativeBuildInputs = [ pkgs.dpkg pkgs.makeWrapper ];

  unpackCmd = "mkdir root ; dpkg-deb -x $curSrc root";

  installPhase = ''
    mkdir -p $out
    cp -r ./usr/* $out/
    substituteInPlace $out/bin/runescape-launcher \
      --replace "/usr/share/games/runescape-launcher/runescape" "$out/share/games/runescape-launcher/runescape"
    patchelf --set-interpreter $(cat ${pkgs.stdenv.cc}/nix-support/dynamic-linker) \
      $out/share/games/runescape-launcher/runescape
    wrapProgram $out/share/games/runescape-launcher/runescape \
      --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib:${env}/lib:${env}/lib64"
  '';
}
```
and now it's building properly. It starts fine but it crashes with the error:
```bash
/nix/store/b7scrq1jhja9s1gnclp0p9ycik5x01cg-runescape-launcher-2.2.4/share/games/runescape-launcher/runescape: /nix/store/f80yzx6jjiwhrxvq62qzr09f3j31188v-runscape-env/lib/libcurl.so.4: no version information available (required by /nix/store/b7scrq1jhja9s1gnclp0p9ycik5x01cg-runescape-launcher-2.2.4/share/games/runescape-launcher/runescape)
Gtk-Message: Failed to load module "canberra-gtk-module"

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "adwaita",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "adwaita",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:23121): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",
/home/fusion809/Jagex/launcher/rs2client: /nix/store/f80yzx6jjiwhrxvq62qzr09f3j31188v-runscape-env/lib/libcurl.so.4: no version information available (required by /home/fusion809/Jagex/launcher/rs2client)
/home/fusion809/Jagex/launcher/rs2client: relocation error: /nix/store/yydnhs7migvlbl48wpsxan1yvq2icbr9-glibc-2.25-49/lib/libresolv.so.2: symbol __res_maybe_init, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference
```
