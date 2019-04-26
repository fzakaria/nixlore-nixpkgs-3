From: "Robert Irelan" <rirelan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Make requested changes
Date: Fri, 26 Apr 2019 19:53:49 +0000
Message-ID: <60285.patch.3376f9f22d7c@nixpkgs.nixlore.dev>
In-Reply-To: <60285@nixpkgs.nixlore.dev>
References: <60285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60285/commits/3376f9f22d7cfb420e693ccd1c18639ca79b0468
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fcitx/0001-Fix-exec_prefix.patch          | 25 +++++++++++++++++++
 .../inputmethods/fcitx/fcitx-configtool.nix   |  6 +----
 2 files changed, 26 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/tools/inputmethods/fcitx/0001-Fix-exec_prefix.patch

diff --git a/pkgs/tools/inputmethods/fcitx/0001-Fix-exec_prefix.patch b/pkgs/tools/inputmethods/fcitx/0001-Fix-exec_prefix.patch
new file mode 100644
index 000000000000..1567a23b3e1b
--- /dev/null
+++ b/pkgs/tools/inputmethods/fcitx/0001-Fix-exec_prefix.patch
@@ -0,0 +1,25 @@
+From 47c46f913add20e894165050fde9e0416bfa8661 Mon Sep 17 00:00:00 2001
+From: Robert Irelan <rirelan@gmail.com>
+Date: Sun, 28 Apr 2019 09:51:08 -0700
+Subject: [PATCH] Fix exec_prefix
+
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 6f1b23d..45ef2fc 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -41,7 +41,7 @@ string(REGEX REPLACE "^[0-9]+\\.[0-9]+\\.([0-9]+).*" "\\1" FCITX4_PATCH_VERSION
+ 
+ set(datadir ${CMAKE_INSTALL_PREFIX}/share)
+ set(localedir ${CMAKE_INSTALL_PREFIX}/share/locale)
+-set(exec_prefix "${CMAKE_INSTALL_PREFIX}")
++set(exec_prefix "${FCITX4_PREFIX}")
+ set(liblocaledir ${CMAKE_INSTALL_PREFIX}/lib/locale)
+ 
+ configure_file(config.h.in config.h)
+-- 
+2.21.0
+
diff --git a/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix b/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
index d9e10ae110c1..8e5007fb48b2 100644
--- a/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
+++ b/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
@@ -21,11 +21,7 @@ stdenv.mkDerivation rec {
 
   # Point exec_prefix to installed location of fcitx-remote (in the fcitx
   # package).
-  preConfigure = ''
-    sed -ie '/^set(exec_prefix /d' CMakeLists.txt
-    substituteInPlace config.h.in \
-      --subst-var-by exec_prefix ${fcitx}
-  '';
+  patches = [ ./0001-Fix-exec_prefix.patch ];
 
   preFixup = ''
     wrapProgram $out/bin/fcitx-config-gtk3 \
