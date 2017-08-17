From: "Sang Hak (Andy) Chun" <sanghak@andychun.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] displaylink: use requireFile instead of fetchurl
Date: Thu, 17 Aug 2017 05:17:07 +0000
Message-ID: <28330.patch.62bfb7195e84@nixpkgs.nixlore.dev>
In-Reply-To: <28330@nixpkgs.nixlore.dev>
References: <28330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28330/commits/62bfb7195e847c456dc7832a599346688e769453
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The direct link used with fetchurl is no longer a direct link (see #28279)
Users will need to accept a EULA and add the source themselves to the store.
---
 .../os-specific/linux/displaylink/default.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
index 1f513786063c..f561a65ea5ca 100644
--- a/pkgs/os-specific/linux/displaylink/default.nix
+++ b/pkgs/os-specific/linux/displaylink/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, lib, fetchurl, unzip, utillinux, libusb1, evdi, systemd, makeWrapper }:
+{ stdenv, lib, fetchurl, unzip, utillinux,
+  libusb1, evdi, systemd, makeWrapper, requireFile }:
 
 let
   arch =
@@ -12,10 +13,22 @@ in stdenv.mkDerivation rec {
   name = "displaylink-${version}";
   version = "1.3.52";
 
-  src = fetchurl {
+  src = requireFile rec {
     name = "displaylink.zip";
-    url = "http://www.displaylink.com/downloads/file?id=744";
     sha256 = "0ridpsxcf761vym0nlpq702qa46ynddzci17bjmyax2pph7khr0k";
+    message = ''
+      In order to install the DisplayLink drivers, you must first
+      comply with DisplayLink's EULA and download the binaries and
+      sources from here:
+
+      http://www.displaylink.com/downloads/file?id=744
+
+      Once you have downloaded the file, please use the following
+      commands and re-run the installation:
+
+      mv \$PWD/"DisplayLink USB Graphics Software for Ubuntu ${version}.zip" \$PWD/${name}
+      nix-prefetch-url file://\$PWD/${name}
+    '';
   };
 
   nativeBuildInputs = [ unzip makeWrapper ];
