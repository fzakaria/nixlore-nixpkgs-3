From: "Antono Vasiljev" <self@antono.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use installPhase instead of builder for BSOD
Date: Mon, 25 Jun 2012 14:26:09 +0000
Message-ID: <26.patch.584ff70a169e@nixpkgs.nixlore.dev>
In-Reply-To: <26@nixpkgs.nixlore.dev>
References: <26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26/commits/584ff70a169ec98c25b3aa62b16bc825c132bc6b
X-GitHub-Login: antono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/bsod/builder.sh  | 8 --------
 pkgs/misc/emulators/bsod/default.nix | 7 +++++--
 2 files changed, 5 insertions(+), 10 deletions(-)
 delete mode 100644 pkgs/misc/emulators/bsod/builder.sh

diff --git a/pkgs/misc/emulators/bsod/builder.sh b/pkgs/misc/emulators/bsod/builder.sh
deleted file mode 100644
index 05637db67710..000000000000
--- a/pkgs/misc/emulators/bsod/builder.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-source $stdenv/setup
-
-tar xvfz $src
-cd bsod-*
-make
-mkdir -p $out/bin
-cp bsod $out/bin
-
diff --git a/pkgs/misc/emulators/bsod/default.nix b/pkgs/misc/emulators/bsod/default.nix
index 7dd1e31b36cc..181a89b66677 100644
--- a/pkgs/misc/emulators/bsod/default.nix
+++ b/pkgs/misc/emulators/bsod/default.nix
@@ -3,8 +3,6 @@
 stdenv.mkDerivation {
   name = "bsod-0.1";
 
-  builder = ./builder.sh;
-
   src = fetchurl {
     url = http://www.vanheusden.com/bsod/bsod-0.1.tgz;
     sha256 = "0hqwacazyq5rhc04j8w8w0j0dgb6ca8k66c9lxf6bsyi6wvbhvmd";
@@ -12,6 +10,11 @@ stdenv.mkDerivation {
 
   buildInputs = [ ncurses ];
 
+  installPhase = ''
+    ensureDir $out/bin
+    cp bsod $out/bin
+  '';
+
   meta = {
     description = "Blue Screen Of Death emulator for Unix";
     longDescription = "
