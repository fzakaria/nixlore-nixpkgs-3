From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 86/95] habitat: build from source
Date: Tue, 28 Jun 2016 05:57:41 +0000
Message-ID: <16567.patch.76d4a0f5ce19@nixpkgs.nixlore.dev>
In-Reply-To: <16567@nixpkgs.nixlore.dev>
References: <16567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16567/commits/76d4a0f5ce192e4a0afa0072d8eabc5484c818db
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/habitat/default.nix    | 39 +++++++------------
 1 file changed, 14 insertions(+), 25 deletions(-)

diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
index 56017a7862b3..d806329e4eec 100644
--- a/pkgs/applications/networking/cluster/habitat/default.nix
+++ b/pkgs/applications/networking/cluster/habitat/default.nix
@@ -1,37 +1,26 @@
-{ stdenv, lib, fetchurl, fetchzip }:
+{ stdenv, lib, fetchFromGitHub, rustPlatform, pkgconfig
+, libsodium, libarchive, openssl }:
 
-let
+with rustPlatform;
 
+buildRustPackage rec {
+  name = "habitat-${version}";
   version = "0.7.0";
 
-  linux = rec {
-    timestamp = "20160614230104";
-    src = fetchurl {
-      url = "https://dl.bintray.com/habitat/stable/linux/x86_64/hab-${version}-${timestamp}-x86_64-linux.tar.gz";
-      sha256 = "1xaclcswvqxwvrxxjv2kabx6v14bp2pwi514gvrvs90sv5ysxh87";
-    };
-  };
-
-  darwin = rec {
-    timestamp = "20160614231131";
-    src = fetchzip {
-      url = "https://dl.bintray.com/habitat/stable/darwin/x86_64/hab-${version}-${timestamp}-x86_64-darwin.zip";
-      sha256 = "1v158a38qch7ax6yxsdd1n89z6gb6fsaj776v11y4i8p7yhcc3a9";
-    };
+  src = fetchFromGitHub {
+    owner = "habitat-sh";
+    repo = "habitat";
+    rev = version;
+    sha256 = "0pacxcc86w4zdakyd6qbz2rqx30rkv1j5aca1fqa1hf1jqg44vg0";
   };
 
-in stdenv.mkDerivation rec {
-  inherit version;
+  sourceRoot = "habitat-${version}-src/components/hab";
 
-  name = "habitat-${version}";
+  depsSha256 = "0bm9f6w7ircji4d1c1fgysna93w0lf8ws7gfkqq80zx92x3lz5z5";
 
-  src = if stdenv.isDarwin then darwin.src else linux.src;
+  buildInputs = [ libsodium libarchive openssl ];
 
-  installPhase =
-    ''
-      mkdir -p $out/bin
-      cp -v hab $out/bin
-    '';
+  nativeBuildInputs = [ pkgconfig ];
 
   meta = with lib; {
     description = "An application automation framework";
