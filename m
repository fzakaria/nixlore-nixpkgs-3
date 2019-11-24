From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] kde2-decoration: 2017-03-15 -> 1.0
Date: Sun, 24 Nov 2019 18:09:04 +0000
Message-ID: <74060.patch.910d75257977@nixpkgs.nixlore.dev>
In-Reply-To: <74060@nixpkgs.nixlore.dev>
References: <74060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74060/commits/910d752579772182051b8bcb4c32a0bc120d5b1c
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+ move under data/themes
---
 pkgs/data/themes/kde2/default.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/misc/themes/kde2/default.nix | 31 -------------------------------
 pkgs/top-level/all-packages.nix   |  4 ++--
 3 files changed, 32 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/data/themes/kde2/default.nix
 delete mode 100644 pkgs/misc/themes/kde2/default.nix

diff --git a/pkgs/data/themes/kde2/default.nix b/pkgs/data/themes/kde2/default.nix
new file mode 100644
index 000000000000..547e4f30aa6c
--- /dev/null
+++ b/pkgs/data/themes/kde2/default.nix
@@ -0,0 +1,30 @@
+{ lib, fetchFromGitHub, mkDerivation
+, cmake, extra-cmake-modules
+, qtbase, kcoreaddons, kdecoration
+}:
+
+mkDerivation rec {
+  pname = "kde2-decoration";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "repos-holder";
+    repo = "kdecoration2-kde2";
+    rev = version;
+    sha256 = "1766z9wscybcqvr828xih93b3rab3hb0ghsf818iflhp1xy0js08";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ cmake extra-cmake-modules ];
+
+  buildInputs = [ qtbase kcoreaddons kdecoration ];
+
+  meta = with lib; {
+    description = "KDE 2 window decoration ported to Plasma 5";
+    homepage = "https://github.com/repos-holder/kdecoration2-kde2";
+    license = licenses.bsd2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ gnidorah ];
+  };
+}
diff --git a/pkgs/misc/themes/kde2/default.nix b/pkgs/misc/themes/kde2/default.nix
deleted file mode 100644
index fac8c38eecae..000000000000
--- a/pkgs/misc/themes/kde2/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchFromGitHub, mkDerivation
-, cmake, extra-cmake-modules
-, qtbase, kcoreaddons, kdecoration }:
-
-let
-  version = "2017-03-15";
-in mkDerivation rec {
-  pname = "kde2-decoration";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "repos-holder";
-    repo = "kdecoration2-kde2";
-    rev = "2a9cf18ac0646b3532d4db2dd28bd73c4c229783";
-    sha256 = "0kilw6sd3blvm6gx9w4w5ivkjfxlv6wnyivw46pwwvhgxqymkbxk";
-  };
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [ cmake extra-cmake-modules ];
-
-  buildInputs = [ qtbase kcoreaddons kdecoration ];
-
-  meta = with stdenv.lib; {
-    description = "KDE 2 window decoration ported to Plasma 5";
-    homepage = src.meta.homepage;
-    license = licenses.bsd2;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ gnidorah ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a738cd4bf418..8294d228202f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4288,8 +4288,6 @@ in
 
   kdbplus = pkgsi686Linux.callPackage ../applications/misc/kdbplus { };
 
-  kde2-decoration = libsForQt5.callPackage ../misc/themes/kde2 { };
-
   keepalived = callPackage ../tools/networking/keepalived { };
 
   kexectools = callPackage ../os-specific/linux/kexectools { };
@@ -17315,6 +17313,8 @@ in
 
   kawkab-mono-font = callPackage ../data/fonts/kawkab-mono {};
 
+  kde2-decoration = libsForQt5.callPackage ../data/themes/kde2 { };
+
   kochi-substitute = callPackage ../data/fonts/kochi-substitute {};
 
   kochi-substitute-naga10 = callPackage ../data/fonts/kochi-substitute-naga10 {};
