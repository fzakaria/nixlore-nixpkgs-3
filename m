From: "deliciouslytyped" <47436522+deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] ghidra: improvements
Date: Wed, 27 Mar 2019 17:58:36 +0000
Message-ID: <58453.patch.afc6e4e7226f@nixpkgs.nixlore.dev>
In-Reply-To: <58453@nixpkgs.nixlore.dev>
References: <58453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58453/commits/afc6e4e7226f3e8a0ab56fee8805958d28dd95e4
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- dont change the name of the ghidra launcher
- wrap more launchers with jdk
---
 pkgs/tools/security/ghidra/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index 71cda94d5f8a..1e0f75830f9f 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -3,6 +3,10 @@
 }: let
 
   pkg_path = "$out/lib/ghidra";
+  jdkWrapper = binName: ''
+    makeWrapper "${pkg_path}/${binName}" "$out/bin/${builtins.baseNameOf binName}" \
+      --prefix PATH : '${lib.makeBinPath [ openjdk11 ]}'
+    '';
 
 in stdenv.mkDerivation {
 
@@ -33,8 +37,13 @@ in stdenv.mkDerivation {
 
   postFixup = ''
     mkdir -p "$out/bin"
-    makeWrapper "${pkg_path}/ghidraRun" "$out/bin/ghidra" \
-      --prefix PATH : ${lib.makeBinPath [ openjdk11 ]}
+    #makeWrapper "${pkg_path}/ghidraRun" "$out/bin/ghidraRun" \
+    #  --prefix PATH : ${lib.makeBinPath [ openjdk11 ]}
+    ${lib.concatMapStrings jdkWrapper [
+        "ghidraRun" "support/analyzeHeadless" "support/buildGhidraJar"
+        "support/convertStorage" "support/dumpGhidraThreads" "support/ghidraDebug"
+        "support/pythonRun" "support/sleigh"
+        ]}
   '';
 
   meta = with lib; {
