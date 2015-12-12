From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stockfish: init at 6
Date: Sat, 12 Dec 2015 22:33:16 +0000
Message-ID: <11670.patch.406015364dfc@nixpkgs.nixlore.dev>
In-Reply-To: <11670@nixpkgs.nixlore.dev>
References: <11670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11670/commits/406015364dfcadb6d9200d99ae325374d8a99de4
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/stockfish/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/games/stockfish/default.nix

diff --git a/pkgs/games/stockfish/default.nix b/pkgs/games/stockfish/default.nix
new file mode 100644
index 000000000000..5948d85ae67a
--- /dev/null
+++ b/pkgs/games/stockfish/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, pkgconfig, pkgs, fetchurl }:
+pkgs.stdenv.mkDerivation {
+  version = "6";
+  name = "stockfish";
+  src = fetchurl {
+    url = https://stockfish.s3.amazonaws.com/stockfish-6-src.zip;
+    sha256 = "a69a371d3f84338cefde4575669bd930d186b046a10fa5ab0f8d1aed6cb204c3";
+  };
+  buildPhase = ''
+  cd src
+  make build ARCH=x86-64
+  '';
+  buildInputs = [
+        stdenv
+        pkgs.unzip
+  ];
+  enableParallelBuilding = true;
+  installPhase = ''
+  mkdir -p $out/bin
+  cp -pr stockfish $out/bin
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5233f2e461c0..445db743b5a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14271,6 +14271,8 @@ let
 
   stardust = callPackage ../games/stardust {};
 
+  stockfish = callPackage ../games/stockfish { };
+
   steamPackages = callPackage ../games/steam { };
   steam = steamPackages.steam-chrootenv.override {
     # DEPRECATED
