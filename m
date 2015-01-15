From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/30] kf5, plasma5, kdeApps: add documentation for maintainers
Date: Thu, 15 Jan 2015 16:15:46 +0000
Message-ID: <5786.patch.5a52ddb243ef@nixpkgs.nixlore.dev>
In-Reply-To: <5786@nixpkgs.nixlore.dev>
References: <5786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5786/commits/5a52ddb243ef1119f14e93b21ed7a6a451f32d68
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde-apps-14.12/default.nix       | 14 ++++++++++++++
 pkgs/desktops/plasma-5.1/default.nix               | 14 ++++++++++++++
 .../libraries/kde-frameworks-5.5/default.nix       | 14 ++++++++++++++
 3 files changed, 42 insertions(+)

diff --git a/pkgs/applications/kde-apps-14.12/default.nix b/pkgs/applications/kde-apps-14.12/default.nix
index d98072f59eaa..13324196e49d 100644
--- a/pkgs/applications/kde-apps-14.12/default.nix
+++ b/pkgs/applications/kde-apps-14.12/default.nix
@@ -1,3 +1,17 @@
+# Maintainer's Notes:
+#
+# Minor updates:
+#  1. Edit ./manifest.sh to point to the updated URL. Upstream sometimes
+#     releases updates that include only the changed packages; in this case,
+#     multiple URLs can be provided and the results will be merged.
+#  2. Run ./manifest.sh and ./dependencies.sh.
+#  3. Build and enjoy.
+#
+# Major updates:
+#  We prefer not to immediately overwrite older versions with major updates, so
+#  make a copy of this directory first. After copying, be sure to delete ./tmp
+#  if it exists. Then follow the minor update instructions.
+
 { autonix, kde4, kf55, pkgs, qt4, stdenv, debug ? false }:
 
 with stdenv.lib; with autonix;
diff --git a/pkgs/desktops/plasma-5.1/default.nix b/pkgs/desktops/plasma-5.1/default.nix
index 3c72cbb32be4..864cc32f7793 100644
--- a/pkgs/desktops/plasma-5.1/default.nix
+++ b/pkgs/desktops/plasma-5.1/default.nix
@@ -1,3 +1,17 @@
+# Maintainer's Notes:
+#
+# Minor updates:
+#  1. Edit ./manifest.sh to point to the updated URL. Upstream sometimes
+#     releases updates that include only the changed packages; in this case,
+#     multiple URLs can be provided and the results will be merged.
+#  2. Run ./manifest.sh and ./dependencies.sh.
+#  3. Build and enjoy.
+#
+# Major updates:
+#  We prefer not to immediately overwrite older versions with major updates, so
+#  make a copy of this directory first. After copying, be sure to delete ./tmp
+#  if it exists. Then follow the minor update instructions.
+
 { autonix, kf55, pkgs, stdenv, debug ? false }:
 
 with stdenv.lib; with autonix;
diff --git a/pkgs/development/libraries/kde-frameworks-5.5/default.nix b/pkgs/development/libraries/kde-frameworks-5.5/default.nix
index 088c6a9b1216..aabbba409808 100644
--- a/pkgs/development/libraries/kde-frameworks-5.5/default.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.5/default.nix
@@ -1,3 +1,17 @@
+# Maintainer's Notes:
+#
+# Minor updates:
+#  1. Edit ./manifest.sh to point to the updated URL. Upstream sometimes
+#     releases updates that include only the changed packages; in this case,
+#     multiple URLs can be provided and the results will be merged.
+#  2. Run ./manifest.sh and ./dependencies.sh.
+#  3. Build and enjoy.
+#
+# Major updates:
+#  We prefer not to immediately overwrite older versions with major updates, so
+#  make a copy of this directory first. After copying, be sure to delete ./tmp
+#  if it exists. Then follow the minor update instructions.
+
 { autonix, fetchurl, pkgs, qt5, stdenv, debug ? false }:
 
 with stdenv.lib; with autonix;
