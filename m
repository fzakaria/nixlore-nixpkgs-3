From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quickserve: save one derivation
Date: Mon, 08 Oct 2018 23:05:35 +0000
Message-ID: <48083.patch.2b71c6b4d77d@nixpkgs.nixlore.dev>
In-Reply-To: <48083@nixpkgs.nixlore.dev>
References: <48083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48083/commits/2b71c6b4d77d9707194cf6bb7cedd7f566765fb4
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/quickserve/default.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/networking/quickserve/default.nix b/pkgs/tools/networking/quickserve/default.nix
index 17aff3f5fbd8..06e5918dccd8 100644
--- a/pkgs/tools/networking/quickserve/default.nix
+++ b/pkgs/tools/networking/quickserve/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchzip, python3, python3Packages, writeScript }: let
+{ stdenv, makeWrapper, fetchzip, python3, python3Packages, writeScript }:
+let
   threaded_servers = python3Packages.buildPythonPackage {
     name = "threaded_servers";
     src = fetchzip {
@@ -9,19 +10,20 @@
     # stuff we don't care about pacserve
     doCheck = false;
   };
-  quickserve = writeScript "quickserve" ''
-    #!/bin/sh
-    ${python3.withPackages (_: [ threaded_servers ])}/bin/python -mThreadedServers.PeeredQuickserve "$@"
-  '';
-
+  wrappedPython = python3.withPackages (_: [ threaded_servers ]);
 in stdenv.mkDerivation {
   name = "quickserve";
   version = "2018";
 
-  phases = [ "buildPhase" ];
-  buildPhase = ''
+  unpackPhase = ":";
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
-    cp ${quickserve} $out/bin/quickserve
+    makeWrapper ${wrappedPython}/bin/python $out/bin/quickserve \
+      --add-flags -mThreadedServers.PeeredQuickserve
+    runHook postInstall
   '';
 
   meta = with stdenv.lib; {
