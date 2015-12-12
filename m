From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chessx: init at 1.2.2
Date: Sat, 12 Dec 2015 22:33:15 +0000
Message-ID: <11670.patch.1e0df9e121b1@nixpkgs.nixlore.dev>
In-Reply-To: <11670@nixpkgs.nixlore.dev>
References: <11670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11670/commits/1e0df9e121b1ff1bb9378c1bf93ae8e49fba912d
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chessx is a chess database GUI. If an engine such as stockfish is
installed, it can also provide access to analysis.
---
 pkgs/games/chessx/default.nix   | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/games/chessx/default.nix

diff --git a/pkgs/games/chessx/default.nix b/pkgs/games/chessx/default.nix
new file mode 100644
index 000000000000..eea5c094ff60
--- /dev/null
+++ b/pkgs/games/chessx/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, pkgconfig, pkgs, qt5, fetchurl }:
+pkgs.stdenv.mkDerivation {
+  name = "chessx";
+  src = fetchurl {
+    url = mirror://sourceforge/chessx/chessx-1.2.2.tgz;
+    sha256 = "85fe797e329d8a2bb54101f602ddd00f2c19a50873492ebefd22519956641caa";
+  };
+  preConfigure = ''
+    qmake -spec linux-g++ chessx.pro
+  '';
+  buildInputs = [
+        stdenv
+        pkgconfig
+        qt5.base
+        qt5.svg
+        qt5.tools
+
+        pkgs.zlib
+  ];
+  enableParallelBuilding = true;
+  installPhase = ''
+      mkdir -p "$out/bin"
+      cp -pr release/chessx "$out/bin"
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d98c327f8ff..5233f2e461c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13971,6 +13971,8 @@ let
 
   chessdb = callPackage ../games/chessdb { };
 
+  chessx = callPackage ../games/chessx { };
+
   chocolateDoom = callPackage ../games/chocolate-doom { };
 
   cockatrice = qt5Libs.callPackage ../games/cockatrice {  };
