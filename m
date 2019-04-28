From: "Christopher Williamson" <christopher@previ.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Moved rambox-pro to rambox pkg
Date: Sun, 28 Apr 2019 16:50:27 +0000
Message-ID: <60380.patch.822614b0ddc0@nixpkgs.nixlore.dev>
In-Reply-To: <60380@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380/commits/822614b0ddc00bf06e057a34c349e7a046a919de
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/rambox-pro/default.nix | 46 -------------------
 .../rambox-pro/remove-bash-args.patch         | 35 --------------
 .../rambox/fix-bash-args.patch                | 35 ++++++++++++++
 .../instant-messengers/rambox/pro.nix         | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 82 insertions(+), 82 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/rambox-pro/remove-bash-args.patch
 create mode 100644 pkgs/applications/networking/instant-messengers/rambox/fix-bash-args.patch
 create mode 100644 pkgs/applications/networking/instant-messengers/rambox/pro.nix

diff --git a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
deleted file mode 100644
index fa26c95032dd..000000000000
--- a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ autoPatchelfHook, electron, fetchurl, makeDesktopItem, makeWrapper, nodePackages, nss, stdenv, xdg_utils, xorg }:
-
-stdenv.mkDerivation rec {
-  pname = "rambox-pro";
-  version = "1.1.2";
-
-  dontBuild = true;
-  dontStrip = true;
-
-  buildInputs = [ nss xorg.libxkbfile ];
-  nativeBuildInputs = [ autoPatchelfHook makeWrapper nodePackages.asar ];
-
-  src = fetchurl {
-    url = "https://github.com/ramboxapp/download/releases/download/v${version}/RamboxPro-${version}-linux-x64.tar.gz";
-    sha256 = "0rrfpl371hp278b02b9b6745ax29yrdfmxrmkxv6d158jzlv0dlr";
-  };
-
-  patches = [ ./remove-bash-args.patch ];
-
-  installPhase = ''
-    mkdir -p $out/bin $out/opt/RamboxPro $out/share/applications
-    asar e resources/app.asar $out/opt/RamboxPro/resources/app.asar.unpacked   
-    ln -s ${desktopItem}/share/applications/* $out/share/applications
-  '';
-
-  postFixup = ''
-    makeWrapper ${electron}/lib/electron/.electron-wrapped $out/bin/ramboxpro \
-      --add-flags "$out/opt/RamboxPro/resources/app.asar.unpacked --without-update" \
-      --prefix PATH : ${xdg_utils}/bin
-  '';
-
-  desktopItem = makeDesktopItem {
-    name = "rambox-pro";
-    exec = "ramboxpro";
-    type = "Application";
-    desktopName = "Rambox Pro";
-  };
-
-  meta = with stdenv.lib; {
-    description = "Messaging and emailing app that combines common web applications into one";
-    homepage = http://rambox.pro;
-    license = licenses.unfree;
-    maintainers = with maintainers; [ chrisaw ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/applications/networking/instant-messengers/rambox-pro/remove-bash-args.patch b/pkgs/applications/networking/instant-messengers/rambox-pro/remove-bash-args.patch
deleted file mode 100644
index 2bc9d3eeac5f..000000000000
--- a/pkgs/applications/networking/instant-messengers/rambox-pro/remove-bash-args.patch
+++ /dev/null
@@ -1,35 +0,0 @@
---- a/resources/app.asar.unpacked/node_modules/ad-block/vendor/depot_tools/create-chromium-git-src
-+++ b/resources/app.asar.unpacked/node_modules/ad-block/vendor/depot_tools/create-chromium-git-src
-@@ -1,4 +1,4 @@
--#!/usr/bin/env -S bash -e
-+#!/usr/bin/env bash
- #
- # Copyright (c) 2009 The Chromium Authors. All rights reserved.
- # Use of this source code is governed by a BSD-style license that can be
-@@ -9,6 +9,8 @@
- # Create and configure a local Chromium git repository.
- #
- 
-+set -e
-+
- GITSERVER="${GITSERVER:-git.chromium.org}"
- SVNSERVER="${SVNSERVER:-svn://svn.chromium.org/chrome}"
- TMP=".create_chromium_git_src.$$"
---- a/resources/app.asar.unpacked/node_modules/ad-block/node_modules/bloom-filter-cpp/vendor/depot_tools/create-chromium-git-src
-+++ b/resources/app.asar.unpacked/node_modules/ad-block/node_modules/bloom-filter-cpp/vendor/depot_tools/create-chromium-git-src
-@@ -1,4 +1,4 @@
--#!/usr/bin/env -S bash -e
-+#!/usr/bin/env bash
- #
- # Copyright (c) 2009 The Chromium Authors. All rights reserved.
- # Use of this source code is governed by a BSD-style license that can be
-@@ -9,6 +9,8 @@
- # Create and configure a local Chromium git repository.
- #
- 
-+set -e
-+
- GITSERVER="${GITSERVER:-git.chromium.org}"
- SVNSERVER="${SVNSERVER:-svn://svn.chromium.org/chrome}"
- TMP=".create_chromium_git_src.$$"
- 
diff --git a/pkgs/applications/networking/instant-messengers/rambox/fix-bash-args.patch b/pkgs/applications/networking/instant-messengers/rambox/fix-bash-args.patch
new file mode 100644
index 000000000000..2bc9d3eeac5f
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/rambox/fix-bash-args.patch
@@ -0,0 +1,35 @@
+--- a/resources/app.asar.unpacked/node_modules/ad-block/vendor/depot_tools/create-chromium-git-src
++++ b/resources/app.asar.unpacked/node_modules/ad-block/vendor/depot_tools/create-chromium-git-src
+@@ -1,4 +1,4 @@
+-#!/usr/bin/env -S bash -e
++#!/usr/bin/env bash
+ #
+ # Copyright (c) 2009 The Chromium Authors. All rights reserved.
+ # Use of this source code is governed by a BSD-style license that can be
+@@ -9,6 +9,8 @@
+ # Create and configure a local Chromium git repository.
+ #
+ 
++set -e
++
+ GITSERVER="${GITSERVER:-git.chromium.org}"
+ SVNSERVER="${SVNSERVER:-svn://svn.chromium.org/chrome}"
+ TMP=".create_chromium_git_src.$$"
+--- a/resources/app.asar.unpacked/node_modules/ad-block/node_modules/bloom-filter-cpp/vendor/depot_tools/create-chromium-git-src
++++ b/resources/app.asar.unpacked/node_modules/ad-block/node_modules/bloom-filter-cpp/vendor/depot_tools/create-chromium-git-src
+@@ -1,4 +1,4 @@
+-#!/usr/bin/env -S bash -e
++#!/usr/bin/env bash
+ #
+ # Copyright (c) 2009 The Chromium Authors. All rights reserved.
+ # Use of this source code is governed by a BSD-style license that can be
+@@ -9,6 +9,8 @@
+ # Create and configure a local Chromium git repository.
+ #
+ 
++set -e
++
+ GITSERVER="${GITSERVER:-git.chromium.org}"
+ SVNSERVER="${SVNSERVER:-svn://svn.chromium.org/chrome}"
+ TMP=".create_chromium_git_src.$$"
+ 
diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
new file mode 100644
index 000000000000..711ed508fef2
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
@@ -0,0 +1,46 @@
+{ autoPatchelfHook, electron, fetchurl, makeDesktopItem, makeWrapper, nodePackages, nss, stdenv, xdg_utils, xorg }:
+
+stdenv.mkDerivation rec {
+  pname = "rambox";
+  version = "1.1.2";
+
+  dontBuild = true;
+  dontStrip = true;
+
+  buildInputs = [ nss xorg.libxkbfile ];
+  nativeBuildInputs = [ autoPatchelfHook makeWrapper nodePackages.asar ];
+
+  src = fetchurl {
+    url = "https://github.com/ramboxapp/download/releases/download/v${version}/RamboxPro-${version}-linux-x64.tar.gz";
+    sha256 = "0rrfpl371hp278b02b9b6745ax29yrdfmxrmkxv6d158jzlv0dlr";
+  };
+
+  patches = [ ./fix-bash-args.patch ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/opt/RamboxPro $out/share/applications
+    asar e resources/app.asar $out/opt/RamboxPro/resources/app.asar.unpacked   
+    ln -s ${desktopItem}/share/applications/* $out/share/applications
+  '';
+
+  postFixup = ''
+    makeWrapper ${electron}/lib/electron/.electron-wrapped $out/bin/ramboxpro \
+      --add-flags "$out/opt/RamboxPro/resources/app.asar.unpacked --without-update" \
+      --prefix PATH : ${xdg_utils}/bin
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = "rambox-pro";
+    exec = "ramboxpro";
+    type = "Application";
+    desktopName = "Rambox Pro";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Messaging and emailing app that combines common web applications into one";
+    homepage = http://rambox.pro;
+    license = licenses.unfree;
+    maintainers = with maintainers; [ chrisaw ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d42376b132c2..77e265fad771 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5347,7 +5347,7 @@ in
 
   rambox = callPackage ../applications/networking/instant-messengers/rambox { };
 
-  rambox-pro = callPackage ../applications/networking/instant-messengers/rambox-pro { };
+  rambox-pro = callPackage ../applications/networking/instant-messengers/rambox/pro.nix { };
 
   ranger = callPackage ../applications/misc/ranger { };
 
