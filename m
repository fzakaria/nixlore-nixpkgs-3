From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] firefox: support building version >=70
Date: Thu, 05 Dec 2019 00:17:21 +0000
Message-ID: <75006.patch.a681dab02ea5@nixpkgs.nixlore.dev>
In-Reply-To: <75006@nixpkgs.nixlore.dev>
References: <75006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75006/commits/a681dab02ea5e640424980cc6f53c772cb8adb61
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/common.nix         | 14 ++++++++++++--
 pkgs/top-level/all-packages.nix                    |  1 -
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 1c6ddfc99eb6..740a0dc49d83 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -12,6 +12,12 @@
 , icu, libpng, jemalloc, glib
 , autoconf213, which, gnused, cargo, rustc, llvmPackages
 , rust-cbindgen, nodejs, nasm, fetchpatch
+
+# backports of newer libraries for stable firefox >= 70
+, nss_3_47_1
+, sqlite_3_30
+, nspr_4_23
+
 , debugBuild ? false
 
 ### optionals
@@ -112,6 +118,10 @@ let
     })
   ] ++ patches;
 
+  nss_pkg = if lib.versionAtLeast ffversion "71" then nss_3_47_1 else nss;
+  nspr_pkg = if lib.versionAtLeast ffversion "71" then nspr_4_23 else nspr;
+  sqlite_pkg = if lib.versionAtLeast ffversion "70" then sqlite_3_30 else sqlite;
+
 in
 
 stdenv.mkDerivation rec {
@@ -133,11 +143,11 @@ stdenv.mkDerivation rec {
     xorg.libX11 xorg.libXrender xorg.libXft xorg.libXt file
     libnotify xorg.pixman yasm libGLU_combined
     xorg.libXScrnSaver xorg.xorgproto
-    xorg.libXext sqlite unzip makeWrapper
+    xorg.libXext sqlite_pkg unzip makeWrapper
     libevent libstartup_notification libvpx /* cairo */
     icu libpng jemalloc glib
   ]
-  ++ lib.optionals (!isTorBrowserLike) [ nspr nss ]
+  ++ lib.optionals (!isTorBrowserLike) [ nspr_pkg nss_pkg ]
   ++ lib.optional (lib.versionOlder ffversion "53") libXdamage
   ++ lib.optional (lib.versionOlder ffversion "61") hunspell
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68a96c8fbfdd..6db21438373f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18276,7 +18276,6 @@ in
       libpng = libpng_apng;
       python = python2;
       gnused = gnused_422;
-      sqlite = sqlite_3_30;
       inherit (darwin.apple_sdk.frameworks) CoreMedia ExceptionHandling
                                             Kerberos AVFoundation MediaToolbox
                                             CoreLocation Foundation AddressBook;
