From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PyCharm Python debugger CPython extension fails on NixOS
Date: Fri, 08 Dec 2017 20:30:48 +0000
Message-ID: <29807.c350364625@nixpkgs.nixlore.dev>
In-Reply-To: <29807@nixpkgs.nixlore.dev>
References: <29807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29807#issuecomment-350364625
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be possible to build those extensions build time.

@mkocha2 Would you know, how to confirm if those extensions have been successfully built? I tried to follow Jetbrain's documentation and build them in ``postInstall`` of PyCharm. From filesystem it looked like proper ``.so`` files were created, but I still got that notification.

``` diff
--- a/pkgs/applications/editors/jetbrains/default.nix      2017-12-08 20:20:01.293558093 +0200
+++ b/pkgs/applications/editors/jetbrains/default.nix 2017-12-08 20:52:28.690932374 +0200
@@ -1,6 +1,6 @@
 { lib, stdenv, callPackage, fetchurl, makeDesktopItem, makeWrapper, patchelf
 , coreutils, gnugrep, which, git, python, unzip, p7zip
-, androidsdk, jdk, cmake, libxml2, zlib, python3, ncurses
+, androidsdk, jdk, cmake, libxml2, zlib, python3, pythonPackages, ncurses
 }:
 
 assert stdenv.isLinux;
@@ -167,9 +167,13 @@
         maintainers = with maintainers; [ jgeerds ];
         platforms = platforms.linux;
       };
-    }).override {
+    }).overrideAttrs (old: {
+      buildInputs = old.buildInputs ++ [ python pythonPackages.setuptools ];
       propagatedUserEnvPkgs = [ python ];
-    };
+      installPhase = old.installPhase + ''
+        python $out/pycharm-*/helpers/pydev/setup_cython.py build_ext --inplace
+      '';
+    });
 
   buildRider = { name, version, src, license, description, wmClass, update-channel }:
     lib.overrideDerivation (mkJetBrainsProduct rec {
```
