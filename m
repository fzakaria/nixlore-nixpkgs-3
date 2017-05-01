From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot link to binary
Date: Mon, 01 May 2017 11:25:12 +0000
Message-ID: <25284.c298320816@nixpkgs.nixlore.dev>
In-Reply-To: <25284@nixpkgs.nixlore.dev>
References: <25284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25284#issuecomment-298320816
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, this is ugly but give this a try:

```diff
--- default.orig.nix    2017-04-29 15:09:38.386806062 +0100
+++ default.nix 2017-05-01 11:55:30.565250705 +0100
@@ -5,6 +5,7 @@
 , dpkg
 , lib
 , gnome2
+, gnome3
 , libgnome_keyring
 , desktop_file_utils
 , python2
@@ -27,6 +28,9 @@
 , udev
 , libxkbcommon
 , xorg
+, makeWrapper
+, gcc-unwrapped
+, coreutils
 }:

 stdenv.mkDerivation rec {
@@ -43,7 +47,7 @@
    propagatedBuildInputs = [
      gnome2.gtk
      gnome2.GConf
-     gnome2.gnome_keyring
+     gnome3.gnome_keyring
      libgnome_keyring
      desktop_file_utils
      python2
@@ -79,6 +83,8 @@
      xorg.libxkbfile
    ];

+   buildInputs = [ makeWrapper ];
+
    phases = [ "unpackPhase" ];

    unpackPhase = ''
@@ -100,6 +106,16 @@
      patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
          --set-rpath $binrp:$out/lib:${stdenv.cc.cc.lib}/lib:${lib.makeLibraryPath propagatedBuildInputs } \
          $out/usr/share/nylas-mail/nylas
+     wrapProgram $out/usr/share/nylas-mail/nylas \
+         --set LD_LIBRARY_PATH "${xorg.libxkbfile}/lib:${gnome3.libgnome_keyring}/lib";
+
+      sed -i 's|/bin/bash|${stdenv.shell}|' $out/usr/share/nylas-mail/resources/apm/bin/apm
+      wrapProgram $out/usr/share/nylas-mail/resources/apm/bin/apm \
+          --set PATH "${coreutils}/bin"
+
+      patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+          --set-rpath ${gcc-unwrapped.lib}/lib \
+          $out/usr/share/nylas-mail/resources/apm/bin/node
    '';

    meta = {
```

Far as I can tell the issue is that plugin management requires launching `$out/usr/share/nylas-mail/resources/apm/bin/apm` script which has its interpreter set to `/bin/bash`. Secondly for reasons unknown the script gets launched without inheriting any of the env variables such as `$PATH` so it can't find `dirname` and friends hence the need for a wrapper to provide `coreutils` on the path. And finally the script launches bundled nodejs executable which needs to be patched..
Mind you this is very much brute force approach so there may well be a cleaner / more idiomatic solution but seems to work for me in terms of listing / installing plugins.
And sorry - not sure about keyrings but my guess would be that they can't be easily swapped.
