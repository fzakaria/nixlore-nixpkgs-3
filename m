From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dejadup init:34.2.
Date: Wed, 24 Aug 2016 14:04:26 +0000
Message-ID: <17844.c242076108@nixpkgs.nixlore.dev>
In-Reply-To: <17844@nixpkgs.nixlore.dev>
References: <17844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17844#issuecomment-242076108
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aww don't give up :/
Maybe just squash it all up to a commit without a module and keep an issue open for the missing module?
Having the package pull-able means people can write the module by importing a small .nix into their _configuration.nix_ instead of building a whole VM \ container tree for it so it won't go to waste...

p.s. don't worry about the help2man double pass shenanigans. I'm pretty sure all the other packages just skip the manual building and never bother with all of this. I only bothered with this since I figured this PR will end with a binary but without a module so the next guy to pull it up will need the man pages. If we didn't care about the man pages it would have been much MUCH simpler:

```
{ stdenv, fetchurl, cmake, pkgconfig, vala_0_32, gettext
, gnome3, libnotify, intltool, itstool, glib, gtk3
, packagekit, libsecret, pcre, libxkbcommon, wrapGAppsHook
, libpthreadstubs, libXdmcp, epoxy, at_spi2_core, dbus
}:

stdenv.mkDerivation rec {
  name = "dejadup-${version}";
  version = "34.2";

  src = fetchurl {
    url = "https://launchpad.net/deja-dup/34/34.2/+download/deja-dup-34.2.tar.xz";
    sha256 = "ff30732f28233e2422d069f1769a725d4a39c91a279c3bf885c4162fd85818bb";
  };

  prePatch = ''
    #Disable help2man and tests
    substituteInPlace CMakeLists.txt \
      --replace "add_subdirectory(man)" "#add_subdirectory(man)" \
      --replace "add_subdirectory(tests)" "#add_subdirectory(tests)"
  '';

  # couldn't find gio/gdesktopappinfo.h
  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";

  buildInputs = [
   cmake pkgconfig vala_0_32 gettext libnotify gnome3.libpeas
   intltool itstool glib gtk3 packagekit libsecret help2man
   pcre libxkbcommon libpthreadstubs libXdmcp epoxy
   at_spi2_core dbus wrapGAppsHook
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

Also, the dependencies aren't some magic. When I started compiling it complained about pcre missing. When I satisfied that it complained about xcb... This continued until I satisfied the last complain with dbus. Some major packages (e.g. webkitgtk) just ignore those warnings...
