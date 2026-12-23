From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ivpn-service: 3.16.1 -> 3.17.1
Date: Wed, 23 Dec 2026 05:41:44 +0000
Message-ID: <606283.patch.ef9b9385d5bc@nixpkgs.nixlore.dev>
In-Reply-To: <606283@nixpkgs.nixlore.dev>
References: <606283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606283/commits/ef9b9385d5bc57fd82e5ba4f756eb9295c218c58
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ivpn/desktop-app/compare/v3.16.1...v3.17.1

Changelog: https://github.com/ivpn/desktop-app/releases/tag/v3.17.1
---
 pkgs/by-name/iv/ivpn-service/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
index 3e1d381b3119..8df34b23536b 100644
--- a/pkgs/by-name/iv/ivpn-service/package.nix
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -17,7 +17,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ivpn-service";
-  version = "3.16.1";
+  version = "3.17.1";
 
   buildInputs = [
     wirelesstools
@@ -29,14 +29,14 @@ buildGoModule (finalAttrs: {
     owner = "ivpn";
     repo = "desktop-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sbi4B9gNzgipsqgTxbPrZRNjB5ulwp0gmCwjYyyYj6o=";
+    hash = "sha256-XwSwh2sKs23PKP4FNkakS4DU5Ik3gp2rBXGgHJhqaRo=";
   };
 
   __structuredAttrs = true;
 
   modRoot = "daemon";
   subPackages = [ "." ];
-  vendorHash = "sha256-tygPc2hyKfiA3mTOlQMi97Zd/Ka1AtYbZqYOTmHZISA=";
+  vendorHash = "sha256-gzv5ZE/GCUK4cCV2r33pN4PTnAeu1secU4vbadI9oiY=";
 
   proxyVendor = true; # .c file
 
@@ -89,6 +89,17 @@ buildGoModule (finalAttrs: {
     install -Dm755 kem-helper $out/bin/kem-helper
   '';
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    for alg in ML-KEM-1024 Classic-McEliece-348864; do
+      bash References/common/kem-helper/test/test.sh "$alg" $out/bin/kem-helper
+    done
+
+    runHook postInstallCheck
+  '';
+
   postFixup = ''
     mkdir -p $out/etc
     cp -r $src/daemon/References/Linux/etc/* $out/etc/
