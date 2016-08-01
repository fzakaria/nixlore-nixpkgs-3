From: "Mounium" <muoniurn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flat-plat: init at 3.20.20160404
Date: Mon, 01 Aug 2016 22:39:04 +0000
Message-ID: <17440.patch.ebaa1f65ad29@nixpkgs.nixlore.dev>
In-Reply-To: <17440@nixpkgs.nixlore.dev>
References: <17440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17440/commits/ebaa1f65ad291ca8e35eb1cf9272b2443ad6cc16
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/flat-plat/default.nix | 31 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/misc/themes/flat-plat/default.nix

diff --git a/pkgs/misc/themes/flat-plat/default.nix b/pkgs/misc/themes/flat-plat/default.nix
new file mode 100644
index 000000000000..f8072048de9e
--- /dev/null
+++ b/pkgs/misc/themes/flat-plat/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, pkgs }:
+
+stdenv.mkDerivation rec {
+  name = "flat-plat-gtk-theme-${version}";
+  version = "3.20.20160404";
+
+  src = fetchurl {
+    url = "https://github.com/nana-4/Flat-Plat/releases/download/${version}/Flat-Plat-${version}.tar.gz";
+    md5 = "32716d645a2d4524dffba78c10b7d294";
+  };
+
+  buildInputs = [ pkgs.gnome3.gnome_themes_standard ];
+
+  preferLocalBuild = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share/themes
+    cp -r .. $out/share/themes
+  '';
+
+  meta = {
+    description = "A Material Design-like flat theme for GTK3, GTK2, and GNOME Shell";
+    homepage = https://github.com/nana-4/Flat-Plat;
+    licence = stdenv.lib.licenses.gpl2;
+    maintainers = [ "Mounium <muoniurn@gmail.com>" ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1ee80f669e1..b7b9d1263534 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -795,6 +795,8 @@ in
 
   filebench = callPackage ../tools/misc/filebench { };
 
+  flat-plat = callPackage ../misc/themes/flat-plat { };
+
   fop = callPackage ../tools/typesetting/fop { };
 
   fondu = callPackage ../tools/misc/fondu { };
