From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add deja-dup
Date: Sat, 30 Sep 2017 14:25:38 +0000
Message-ID: <29955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29955
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Deja-dup is a good graphical frontend to duplicity.However I don't seem able to build it on nixos


### Steps to reproduce
The following nix expression fails with `error: Package 'goa-1.0' not found in specified Vala API directories or GObject-Introspection GIR directories`

```

{ stdenv, fetchurl, meson, pkgconfig, vala, gettext
, gnome3, libnotify, intltool, itstool, glib, gtk3
, packagekit, libsecret, pcre, libxkbcommon, wrapGAppsHook
, libpthreadstubs, libXdmcp, epoxy, at_spi2_core, dbus,libgpgerror
,appstream-glib,desktop_file_utils,ninja
}:

stdenv.mkDerivation rec {
  name = "deja-dup-${version}";
  version = "36.1";

  src = fetchurl {
    url = "https://launchpad.net/deja-dup/36/${version}/+download/deja-dup-${version}.tar.xz";
    sha256 = "1s48k2sxrpwkzp37s4x7934lyg5194c47nv9ks15rksd5s0alnld";
  };

  /*prePatch = ''
    #Disable goa(?)
    substituteInPlace deja-dup/meson.build \
      --replace "goa_dep," "" 
  '';*/

  # couldn't find gio/gdesktopappinfo.h
  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";

  buildInputs = [
   meson pkgconfig vala gettext libnotify gnome3.libpeas
   intltool itstool glib gtk3 packagekit libsecret# help2man
   pcre libxkbcommon libpthreadstubs libXdmcp epoxy gnome3.nautilus
   at_spi2_core dbus wrapGAppsHook gnome3.gnome_online_accounts
   libgpgerror appstream-glib desktop_file_utils ninja
  ];

  meta = with stdenv.lib; {
    description = "A simple backup tool";
    longDescription = ''
      Déjà Dup is a simple backup tool. It hides the complexity \
      of backing up the Right Way (encrypted, off-site, and regular) \
      and uses duplicity as the backend.
    '';
    homepage = https://launchpad.net/deja-dup;
    license = with licenses; gpl3;
    maintainers = with maintainers; [ ];
    platforms = with platforms; linux;
  };
}
```


## Technical details

* System: 18.03pre116572.9824ca6975)
* Nix version: 1.11.15
* Nixpkgs version:18.03pre-git
* Sandboxing enabled:false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29955
