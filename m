From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macopix: init at 1.7.4
Date: Thu, 12 Nov 2015 21:19:21 +0000
Message-ID: <10992.patch.394d5176c23c@nixpkgs.nixlore.dev>
In-Reply-To: <10992@nixpkgs.nixlore.dev>
References: <10992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10992/commits/394d5176c23c10a67fd3f0b5cdc141da29547651
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/macopix/default.nix  | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix |  4 ++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/games/macopix/default.nix

diff --git a/pkgs/games/macopix/default.nix b/pkgs/games/macopix/default.nix
new file mode 100644
index 000000000000..ce0691dae1b4
--- /dev/null
+++ b/pkgs/games/macopix/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, fetchurl, pkgconfig, gtk, openssl }:
+
+stdenv.mkDerivation rec {
+  name = "macopix-1.7.4";
+
+  src = fetchurl {
+    url = "http://rosegray.sakura.ne.jp/macopix/${name}.tar.bz2";
+    sha256 = "0sgnr0wrw3hglcnsyvipll7icfv69ssmyw584zfhk1rgramlkzyb";
+  };
+
+  buildInputs = [ pkgconfig gtk openssl ];
+
+  meta = {
+    description = "Mascot Constructive Pilot for X";
+    homepage = http://rosegray.sakura.ne.jp/macopix/index-e.html;
+    license = stdenv.lib.licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 747932298b85..312c2c1d4659 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13906,6 +13906,10 @@ let
     guile = guile_1_8;
   };
 
+  macopix = callPackage ../games/macopix {
+    gtk = gtk2;
+  };
+
   mars = callPackage ../games/mars { };
 
   megaglest = callPackage ../games/megaglest {};
