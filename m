From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ct: rename executable from internal to ct
Date: Wed, 19 Jul 2017 05:10:30 +0000
Message-ID: <27486.patch.e965f3c8f3bc@nixpkgs.nixlore.dev>
In-Reply-To: <27486@nixpkgs.nixlore.dev>
References: <27486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27486/commits/e965f3c8f3bc002cb4cc42c0064dfe9b13eb6637
X-GitHub-Login: pop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ct/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/ct/default.nix b/pkgs/development/tools/ct/default.nix
index 278e83448a8a..004903dfa93c 100644
--- a/pkgs/development/tools/ct/default.nix
+++ b/pkgs/development/tools/ct/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchFromGitHub, buildGoPackage }:
- 
+
 with lib;
 
 buildGoPackage rec {
@@ -8,9 +8,6 @@ buildGoPackage rec {
 
   goPackagePath = "github.com/coreos/container-linux-config-transpiler";
 
-  outputs = [ "out" "bin" ];
-  outputBin = "bin";
-
   src = fetchFromGitHub {
     owner = "coreos";
     repo = "container-linux-config-transpiler";
@@ -22,6 +19,11 @@ buildGoPackage rec {
     -ldflags=-X ${goPackagePath}/internal/version.Raw=v${version}
   '';
 
+  postInstall = ''
+    mv $bin/bin/{internal,ct}
+    rm $bin/bin/tools
+  '';
+
   meta = {
     description = "Convert a Container Linux Config into Ignition";
     license = licenses.asl20;
