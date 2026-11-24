From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libmodsecurity: modernize
Date: Tue, 24 Nov 2026 07:01:07 +0000
Message-ID: <592450.patch.c814539aeb61@nixpkgs.nixlore.dev>
In-Reply-To: <592450@nixpkgs.nixlore.dev>
References: <592450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592450/commits/c814539aeb613691cf12485ccd34062cf14cdc14
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmodsecurity/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libmodsecurity/package.nix b/pkgs/by-name/li/libmodsecurity/package.nix
index 30453ff1ccd9..de9f71d83110 100644
--- a/pkgs/by-name/li/libmodsecurity/package.nix
+++ b/pkgs/by-name/li/libmodsecurity/package.nix
@@ -16,6 +16,7 @@
   ssdeep,
   yajl,
   nixosTests,
+  nix-update-script,
 }:
 let
   lua = lua5_5;
@@ -28,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "owasp-modsecurity";
     repo = "ModSecurity";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-OebDDhaOQfOf22MoQ1htHwB25O52OnJBSzZlxhnJ0Zo=";
     fetchSubmodules = true;
   };
@@ -91,20 +92,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     mkdir -p $out/share/modsecurity
-    cp ${finalAttrs.src}/{AUTHORS,CHANGES,LICENSE,README.md,modsecurity.conf-recommended,unicode.mapping} $out/share/modsecurity
+    cp {AUTHORS,CHANGES,LICENSE,README.md,modsecurity.conf-recommended,unicode.mapping} $out/share/modsecurity
   '';
 
   enableParallelBuilding = true;
 
-  passthru.tests = {
-    nginx-modsecurity = nixosTests.nginx.mainline.modsecurity;
+  passthru = {
+    tests = {
+      nginx-modsecurity = nixosTests.nginx.mainline.modsecurity;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
     homepage = "https://github.com/owasp-modsecurity/ModSecurity";
-    description = ''
-      ModSecurity v3 library component.
-    '';
+    changelog = "https://github.com/owasp-modsecurity/ModSecurity/releases/tag/${finalAttrs.src.tag}";
+    description = "ModSecurity v3 library component";
     longDescription = ''
       Libmodsecurity is one component of the ModSecurity v3 project. The
       library codebase serves as an interface to ModSecurity Connectors taking
