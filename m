From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epkowa: added Perfection V500 support
Date: Sun, 24 Jun 2018 14:41:03 +0000
Message-ID: <42436.c399761532@nixpkgs.nixlore.dev>
In-Reply-To: <42436@nixpkgs.nixlore.dev>
References: <42436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42436#issuecomment-399761532
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice ! I checked, the older plugin still works :)
To build this I needed this diff:
```diff
diff --git a/pkgs/misc/drivers/epkowa/default.nix b/pkgs/misc/drivers/epkowa/default.nix
index e0196701994..ca7ac4b4152 100644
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
```
The part about getopt seems to be due to a refactoring around utillinux (see https://github.com/NixOS/nixpkgs/commit/ce8ce600ae41d3899e4a556fa9ff8a1a34374063) and the part about meta is because the plugin is unfree so specifying it explicitely is somewhat important.
