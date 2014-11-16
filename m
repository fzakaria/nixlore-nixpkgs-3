From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] glibc: In linux stdenv, use $out/bin/sh instead of /bin/sh
Date: Sun, 16 Nov 2014 00:19:38 +0000
Message-ID: <4998.patch.f998a21fdfe3@nixpkgs.nixlore.dev>
In-Reply-To: <4998@nixpkgs.nixlore.dev>
References: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998/commits/f998a21fdfe351f38cc1c5c70d02c75f6c19401a
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/2.19/default.nix | 10 ++++++++++
 pkgs/stdenv/linux/default.nix                     |  3 ++-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glibc/2.19/default.nix b/pkgs/development/libraries/glibc/2.19/default.nix
index 52a94bd0a0d5..b3280a2acffe 100644
--- a/pkgs/development/libraries/glibc/2.19/default.nix
+++ b/pkgs/development/libraries/glibc/2.19/default.nix
@@ -6,6 +6,7 @@
 , gccCross ? null
 , debugSymbols ? false
 , withGd ? false, gd ? null, libpng ? null
+, combineWithShell ? false
 }:
 
 assert stdenv.gcc.gcc != null;
@@ -16,10 +17,19 @@ let
 in
   build cross ({
     name = "glibc"
+      + stdenv.lib.optionalString combineWithShell "-and-shell"
       + stdenv.lib.optionalString (hurdHeaders != null) "-hurd"
       + stdenv.lib.optionalString debugSymbols "-debug"
       + stdenv.lib.optionalString withGd "-gd";
 
+    postPatch = if combineWithShell then ''
+      mkdir -p $out/bin
+      ln -sv /bin/sh $out/bin
+      find . -type f -print0 | xargs -0 sed -i "s@/bin/sh@$out/bin/sh@g"
+      # Fake out make
+      touch locale/programs/{charmap,locfile}-kw.h
+    '' else null;
+
     inherit fetchurl fetchgit stdenv kernelHeaders installLocales
       profilingLibraries gccCross withGd gd libpng;
 
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 76849c2c61ab..1e8ea79f41f7 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -190,7 +190,8 @@ rec {
 
     overrides = pkgs: {
       inherit (stage1.pkgs) perl binutils paxctl;
-      # This also contains the full, dynamically linked, final Glibc.
+      # This is the full, dynamically linked, final Glibc.
+      glibc = pkgs.glibc.override { combineWithShell = true; };
     };
   };
 
