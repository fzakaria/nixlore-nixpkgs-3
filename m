From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dejadup init:34.2.
Date: Wed, 24 Aug 2016 05:56:58 +0000
Message-ID: <17844.c241965027@nixpkgs.nixlore.dev>
In-Reply-To: <17844@nixpkgs.nixlore.dev>
References: <17844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17844#issuecomment-241965027
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will get you compiled with the docs:

```
{ stdenv, fetchurl, cmake, pkgconfig, vala_0_32, gettext
, gnome3, libnotify, intltool, itstool, glib, gtk3
, packagekit, libsecret, pcre, libxkbcommon, wrapGAppsHook
, libpthreadstubs, libXdmcp, epoxy, at_spi2_core, dbus
, docSupport ? true, help2man ? null
}:
assert docSupport -> help2man != null;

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
  '' + stdenv.lib.optionalString docSupport ''
    #Use Nix's help2man
    rm man/help2man
    sed -i 's,{CMAKE_CURRENT_SOURCE_DIR}/help2man,()${help2man}/bin/help2man,g' man/CMakeLists.txt
  '';

  postInstall = stdenv.lib.optionalString docSupport ''
    #2nd pass for help2man
    unset wrapGAppsHookHasRun
    cd ..
    sed -i 's,{CMAKE_BINARY_DIR}/deja-dup/preferences,(out)/bin,g' man/CMakeLists.txt
    sed -i 's,{CMAKE_BINARY_DIR}/deja-dup,(out)/bin,g' man/CMakeLists.txt
    sed -i 's,-L en_US.UTF-8,,g' man/CMakeLists.txt
    substituteInPlace CMakeLists.txt \
      --replace "#add_subdirectory(man)" "add_subdirectory(man)"
    cmake -DCMAKE_INSTALL_PREFIX:PATH=$out .
    make
    rm -rf $out/*
    make install
  '';

  # couldn't find gio/gdesktopappinfo.h
  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";

  buildInputs = [
   cmake pkgconfig vala_0_32 gettext libnotify gnome3.libpeas
   intltool itstool glib gtk3 packagekit libsecret help2man
   pcre libxkbcommon libpthreadstubs libXdmcp epoxy
   at_spi2_core dbus wrapGAppsHook help2man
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

You'll also want to write the module for the service; And maybe move some stuff to native inputs... Probably propagate dbus as well...

Good luck :)

p.s. The issue was that help2man creates docs based on the binary's --help arg invocation. Since Nix needs to wrap the binary first, the execution failed and broke the build. So, I broke it down to two passes:
1. Run without help2man by editing out the invocation.
2. Restore the invocation and build everything again while pointing to the already wrapped binaries.

I've also switched to the help2man nix packages, disabled the tests & and made sure the _man/CMakeLists.txt_ paths are correct (using the already compiled binary and the packaged help2man).

Anyhow, if you don't want the man pages and to recompile, just set the _docSupport_ flag to _false_.
