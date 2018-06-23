From: "Massimo Redaelli" <m.redaelli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix for master
Date: Sat, 23 Jun 2018 15:12:02 +0000
Message-ID: <42436.patch.4dae72c8797e@nixpkgs.nixlore.dev>
In-Reply-To: <42436@nixpkgs.nixlore.dev>
References: <42436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42436/commits/4dae72c8797eb9f0bad0579bb4690e51d6545e9e
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/epkowa/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/drivers/epkowa/default.nix b/pkgs/misc/drivers/epkowa/default.nix
index e01967019943..ca7ac4b41528 100644
--- a/pkgs/misc/drivers/epkowa/default.nix
+++ b/pkgs/misc/drivers/epkowa/default.nix
@@ -6,7 +6,7 @@ libxslt,
 libusb,
 sane-backends,
 rpm, cpio,
-eject,
+getopt,
 patchelf, gcc
 }:
 
@@ -55,6 +55,7 @@ let plugins = {
         '';
       hw = "Perfection V500 Photo";
       };
+    meta = common_meta // { description = "iscan esci x770 plugin for "+passthru.hw; };
     };
   f720 = stdenv.mkDerivation rec {
     name = "iscan-gt-f720-bundle";
@@ -155,7 +156,7 @@ stdenv.mkDerivation rec {
     '';
   postFixup = ''
     # iscan-registry is a shell script requiring getopt
-    wrapProgram $out/bin/iscan-registry --prefix PATH : ${eject}/bin
+    wrapProgram $out/bin/iscan-registry --prefix PATH : ${getopt}/bin
     registry=$out/bin/iscan-registry;
     '' +
     stdenv.lib.concatStrings (stdenv.lib.mapAttrsToList (name: value: ''
