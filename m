From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] ghidra: normalize indentation
Date: Wed, 27 Mar 2019 17:58:45 +0000
Message-ID: <58453.patch.fb632f8a99eb@nixpkgs.nixlore.dev>
In-Reply-To: <58453@nixpkgs.nixlore.dev>
References: <58453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58453/commits/fb632f8a99eb414fe87f53951e866d9eb6cf64ee
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/default.nix | 11 +++++------
 pkgs/tools/security/ghidra/eclipse.nix | 15 ++++++++-------
 pkgs/tools/security/ghidra/ghidra.nix  |  6 ++----
 3 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index 0cb211af05ed..1d170214278b 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -2,9 +2,8 @@
 let
   ghidra = pkgs.callPackage ./ghidra.nix {};
   ghidraDev = import ./eclipse.nix (ghidra + "/lib/ghidra/Extensions/Eclipse/GhidraDev/GhidraDev-2.0.0.zip");
-in
-  ghidra // {
-    passthru = {
-      inherit ghidraDev;
-      };
-    }
+in ghidra // {
+  passthru = {
+    inherit ghidraDev;
+  };
+}
diff --git a/pkgs/tools/security/ghidra/eclipse.nix b/pkgs/tools/security/ghidra/eclipse.nix
index fdb1b8622f3e..6432e6193d15 100644
--- a/pkgs/tools/security/ghidra/eclipse.nix
+++ b/pkgs/tools/security/ghidra/eclipse.nix
@@ -1,9 +1,10 @@
-ghidraDevZip: {eclipses, fetchzip}:
-  eclipses.plugins.buildEclipseUpdateSite rec {
-    name = "GhidraDev";
-    version = "2.0.0";
+ghidraDevZip: { eclipses, fetchzip }:
 
-    sourceRoot = ".";
+eclipses.plugins.buildEclipseUpdateSite rec {
+  name = "GhidraDev";
+  version = "2.0.0";
 
-    src = ghidraDevZip;
-    }
+  sourceRoot = ".";
+
+  src = ghidraDevZip;
+}
diff --git a/pkgs/tools/security/ghidra/ghidra.nix b/pkgs/tools/security/ghidra/ghidra.nix
index b31ef9642779..82fecbc4ae32 100644
--- a/pkgs/tools/security/ghidra/ghidra.nix
+++ b/pkgs/tools/security/ghidra/ghidra.nix
@@ -1,15 +1,14 @@
 { stdenv, fetchurl, unzip, lib, makeWrapper, autoPatchelfHook
 , openjdk11, pam
-}: let
+}:
 
+let
   pkg_path = "$out/lib/ghidra";
   jdkWrapper = binName: ''
     makeWrapper "${pkg_path}/${binName}" "$out/bin/${builtins.baseNameOf binName}" \
       --prefix PATH : '${lib.makeBinPath [ openjdk11 ]}'
     '';
-
 in stdenv.mkDerivation {
-
   name = "ghidra-9.0";
 
   src = fetchurl {
@@ -51,5 +50,4 @@ in stdenv.mkDerivation {
     license = licenses.asl20;
     maintainers = [ maintainers.ck3d ];
   };
-
 }
