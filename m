From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] account-utils: add update script
Date: Thu, 24 Dec 2026 15:55:26 +0000
Message-ID: <606960.patch.76b71c7111ea@nixpkgs.nixlore.dev>
In-Reply-To: <606960@nixpkgs.nixlore.dev>
References: <606960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606960/commits/76b71c7111eaf296bf706712b3ae037dda92a6bd
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/account-utils/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/account-utils/package.nix b/pkgs/by-name/ac/account-utils/package.nix
index fcd14092bcae..13b955cdc801 100644
--- a/pkgs/by-name/ac/account-utils/package.nix
+++ b/pkgs/by-name/ac/account-utils/package.nix
@@ -14,6 +14,7 @@
   docbook-xsl-ns,
   libxslt,
   nixosTests,
+  nix-update-script,
 }:
 let
   selinuxSupport = lib.meta.availableOn stdenv.hostPlatform libselinux;
@@ -56,8 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  passthru.tests = {
-    inherit (nixosTests) login-nosuid;
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) login-nosuid;
+    };
   };
 
   meta = {
