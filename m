From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mate-common: init at 1.14.1
Date: Mon, 30 May 2016 18:43:08 +0000
Message-ID: <15837.patch.5c221d0b0006@nixpkgs.nixlore.dev>
In-Reply-To: <15837@nixpkgs.nixlore.dev>
References: <15837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15837/commits/5c221d0b000658832b3c99d4f3eceadfb82edf29
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/default.nix             |  4 ++++
 pkgs/desktops/mate/mate-common/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  4 ++++
 3 files changed, 29 insertions(+)
 create mode 100644 pkgs/desktops/mate/default.nix
 create mode 100644 pkgs/desktops/mate/mate-common/default.nix

diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
new file mode 100644
index 000000000000..bf0050a4ec2f
--- /dev/null
+++ b/pkgs/desktops/mate/default.nix
@@ -0,0 +1,4 @@
+{ callPackage, pkgs }:
+rec {
+  mate-common = callPackage ./mate-common { };
+}
diff --git a/pkgs/desktops/mate/mate-common/default.nix b/pkgs/desktops/mate/mate-common/default.nix
new file mode 100644
index 000000000000..2f95043097d0
--- /dev/null
+++ b/pkgs/desktops/mate/mate-common/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "mate-common-${version}";
+  version = "${major-ver}.${minor-ver}";
+  major-ver = "1.14";
+  minor-ver = "0";
+
+  src = fetchurl {
+    url = "http://pub.mate-desktop.org/releases/${major-ver}/${name}.tar.xz";
+    sha256 = "1xkcwn3w6vrgnkcw7mcvihrsqclpkbqqxs1ivj4cq0dkqrm1kdq4";
+  };
+
+  meta = {
+    description = "Common files for development of MATE packages";
+    homepage = "http://mate-desktop.org";
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.romildo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a05669559bd..1a44a7a4bd04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15730,6 +15730,10 @@ in
 
     in makeOverridable makePackages extra;
 
+  mate = recurseIntoAttrs (callPackage ../desktops/mate {
+    callPackage = newScope pkgs.mate;
+  });
+
   pantheon = recurseIntoAttrs rec {
     callPackage = newScope pkgs.pantheon;
     pantheon-terminal = callPackage ../desktops/pantheon/apps/pantheon-terminal { };
