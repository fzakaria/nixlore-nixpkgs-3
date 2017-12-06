From: "baldo" <baldo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchwork: init at 3.8.0 (WIP)
Date: Wed, 06 Dec 2017 20:30:54 +0000
Message-ID: <31052.c349765353@nixpkgs.nixlore.dev>
In-Reply-To: <31052@nixpkgs.nixlore.dev>
References: <31052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31052#issuecomment-349765353
X-GitHub-Login: baldo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, not sure if this helps, but I think it might be worth sharing. I got patchwork compiling and running via the following shell.nix (it's rough, but it works):
```nix
with import <nixpkgs> {};
with pkgs;

let pwEnv = buildEnv {
  name = "pwenv";
  paths = [
    alsaLib
    atk
    binutils
    bzip2
    cairo
    cups
    dbus.lib
    expat
    fontconfig
    freetype
    fuse
    gcc
    gdk_pixbuf
    glib
    glibc
    gnome2.gtk
    gnome3.gconf
    gnumake
    libcap
    libgpgerror
    libnotify
    libsodium
    nspr
    nss
    pango
    readline
    systemd
    udev
    udev
    xorg.kbproto
    xorg.libX11
    xorg.libXScrnSaver
    xorg.libXcomposite
    xorg.libXcursor
    xorg.libXdamage
    xorg.libXext
    xorg.libXfixes
    xorg.libXi
    xorg.libXrandr
    xorg.libXrender
    xorg.libXtst
    xorg.libxcb
    xorg.libxkbfile
    xorg.xproto
    zlib
  ];
  extraOutputsToInstall = [ "lib" "dev" "out" ];
}; in

(pkgs.buildFHSUserEnv {
  name = "patchwork";

  targetPkgs = pkgs: (with pkgs; [
    nodejs-8_x
    git
    python
    pwEnv
  ]);

  extraOutputsToInstall = [ "lib" "dev" "out" ];

  extraBuildCommands = ''
    (cd usr/lib64 && ln -sv libbz2.so.1.0.* libbz2.so.1.0)
  '';

  profile = ''
    export npm_config_cache="/tmp/pw-npm-cache/"
    export npm_config_devdir="/tmp/pw-gyp/"
    export ELECTRON_CACHE="/tmp/pw-electron-cache/"

    export CFLAGS="$NIX_CFLAGS_COMPILE"
    export CXXFLAGS="$NIX_CFLAGS_COMPILE"
    export LDFLAGS="$NIX_LDFLAGS_BEFORE"
  '';
}).env
```
