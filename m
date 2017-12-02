From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kio: patch for Qt 5.9.3
Date: Sat, 02 Dec 2017 14:24:50 +0000
Message-ID: <32253.patch.4de891ca1381@nixpkgs.nixlore.dev>
In-Reply-To: <32253@nixpkgs.nixlore.dev>
References: <32253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32253/commits/4de891ca1381400fc08ca525f76cc5d089f2d675
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kio cannot create folders under Qt 5.9.3 unless we apply these upstream
patches.
---
 .../libraries/kde-frameworks/kio/default.nix   | 18 ++++++++++++++++--
 .../libraries/kde-frameworks/kio/series        |  2 --
 2 files changed, 16 insertions(+), 4 deletions(-)
 delete mode 100644 pkgs/development/libraries/kde-frameworks/kio/series

diff --git a/pkgs/development/libraries/kde-frameworks/kio/default.nix b/pkgs/development/libraries/kde-frameworks/kio/default.nix
index e4e4c90bfe14..e79f7258fc9c 100644
--- a/pkgs/development/libraries/kde-frameworks/kio/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/kio/default.nix
@@ -1,5 +1,5 @@
 {
-  mkDerivation, lib, copyPathsToStore,
+  mkDerivation, lib, fetchpatch,
   extra-cmake-modules, kdoctools,
   karchive, kbookmarks, kcompletion, kconfig, kconfigwidgets, kcoreaddons,
   kdbusaddons, ki18n, kiconthemes, kitemviews, kjobwidgets, knotifications,
@@ -19,5 +19,19 @@ mkDerivation {
     kbookmarks kcompletion kconfig kcoreaddons kitemviews kjobwidgets kservice
     kxmlgui qtbase solid
   ];
-  patches = (copyPathsToStore (lib.readPathsFromFile ./. ./series));
+  patches =
+    [
+      ./samba-search-path.patch
+      ./kio-debug-module-loader.patch
+
+      # Fix kio-5.40.0 with Qt 5.9.3
+      (fetchpatch {
+        url = "https://cgit.kde.org/kio.git/patch/?id=2353119aae8f03565bc7779ed1d597d266f5afda";
+        sha256 = "19pidf98jm2hx1bga55r4jdjn96xdygasi004s97hpn9bn4nl1hj";
+      })
+      (fetchpatch {
+        url = "https://cgit.kde.org/kio.git/patch/?id=298c0e734efdd8a7b66a531959e3fb5357a6495d";
+        sha256 = "1x6m4ivj5001n63z2hmcz0za00l5am2h5a49fs8w051vnmaf13gz";
+      })
+    ];
 }
diff --git a/pkgs/development/libraries/kde-frameworks/kio/series b/pkgs/development/libraries/kde-frameworks/kio/series
deleted file mode 100644
index 5330c40a3306..000000000000
--- a/pkgs/development/libraries/kde-frameworks/kio/series
+++ /dev/null
@@ -1,2 +0,0 @@
-samba-search-path.patch
-kio-debug-module-loader.patch
