From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] ktexteditor: backport bug fixes for Plasma 5.8
Date: Sat, 05 Nov 2016 19:53:31 +0000
Message-ID: <20197.patch.899eb795878a@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197/commits/899eb795878a1a53cebb925ed6c4bac50a824374
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/ktexteditor.nix  | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/ktexteditor.nix b/pkgs/development/libraries/kde-frameworks/ktexteditor.nix
index 8cd7e95b659a..a0ea46db224d 100644
--- a/pkgs/development/libraries/kde-frameworks/ktexteditor.nix
+++ b/pkgs/development/libraries/kde-frameworks/ktexteditor.nix
@@ -1,4 +1,4 @@
-{ kdeFramework, lib, copyPathsToStore
+{ kdeFramework, lib, copyPathsToStore, fetchurl
 , ecm, perl
 , karchive, kconfig, kguiaddons, kiconthemes, kparts
 , libgit2
@@ -9,6 +9,23 @@
 kdeFramework {
   name = "ktexteditor";
   meta = { maintainers = [ lib.maintainers.ttuegel ]; };
+  patches = [
+    (fetchurl {
+      url = "https://cgit.kde.org/ktexteditor.git/patch/?id=2c4feeb0c9107732399f8ae3dacea3124572f345";
+      sha256 = "13pq9h9iry8c59cnv9gfwgvb7vaj3dz5hmc5wkjqf8iwc1fv4m1v";
+      name = "ktexteditor-searchbar-enter-methods.patch";
+    })
+    (fetchurl {
+      url = "https://cgit.kde.org/ktexteditor.git/patch/?id=09a1e864d54735ebcab6bf31198fdef969b92a67";
+      sha256 = "120743xbh5rx4zjd2p0bjki9kkv1qmxsrgd8qlis7x2szrlhrb46";
+      name = "ktexteditor-text-folding-cursor-valid.patch";
+    })
+    (fetchurl {
+      url = "https://cgit.kde.org/ktexteditor.git/patch/?id=86f1dde943389bbf211ec1cde3f27c9681351d3f";
+      sha256 = "0al3g1gg7rw7c71vgwpfdz7qpdyhyq11338f4ady6zssj6xx1i4k";
+      name = "ktexteditor-multiple-messages.patch";
+    })
+  ];
   nativeBuildInputs = [ ecm perl ];
   propagatedBuildInputs = [
     karchive kconfig kguiaddons ki18n kiconthemes kio kparts libgit2 qtscript
