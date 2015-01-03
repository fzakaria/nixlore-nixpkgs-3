From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnubg: initial package at 1.04.000
Date: Sat, 03 Jan 2015 00:13:33 +0000
Message-ID: <5538.patch.8bde40359a25@nixpkgs.nixlore.dev>
In-Reply-To: <5538@nixpkgs.nixlore.dev>
References: <5538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5538/commits/8bde40359a2504dd6bc02cccebe3099ba305c22b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gnubg/default.nix    | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/games/gnubg/default.nix

diff --git a/pkgs/games/gnubg/default.nix b/pkgs/games/gnubg/default.nix
new file mode 100644
index 000000000000..00ae4e28860a
--- /dev/null
+++ b/pkgs/games/gnubg/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchurl, pkgconfig, glib, python, gtk2 }:
+
+let version = "1.04.000"; in
+stdenv.mkDerivation {
+  name = "gnubg-"+version;
+
+  src = fetchurl {
+    url = "http://gnubg.org/media/sources/gnubg-release-${version}-sources.tar.gz";
+    sha256 = "0gsfl6qbj529d1jg3bkyj9m7bvb566wd7pq5fslgg5yn6c6rbjk6";
+  };
+
+  buildInputs = [ pkgconfig python glib gtk2 ];
+
+  configureFlags = [ "--with-gtk" "--with--board3d" ];
+
+  meta = with stdenv.lib;
+    { description = "World class backgammon application.";
+      homepage = http://www.gnubg.org/;
+      license = licenses.gpl3;
+      maintainers = [ maintainers.emery ];
+      platforms = platforms.linux;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7813320b14d..72179852211c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11567,6 +11567,8 @@ let
 
   gltron = callPackage ../games/gltron { };
 
+  gnubg = callPackage ../games/gnubg { };
+
   gnuchess = callPackage ../games/gnuchess { };
 
   gnugo = callPackage ../games/gnugo { };
