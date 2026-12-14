From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] optee-os: 4.7.0 -> 4.11.0
Date: Mon, 14 Dec 2026 00:27:35 +0000
Message-ID: <602133.patch.0567d68411be@nixpkgs.nixlore.dev>
In-Reply-To: <602133@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133/commits/0567d68411be8c61d9a25a44e61a43b2e1f9a4d1
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214002735.2l_L_bf0D9tLfapVf2lK6hNMCVm3uUg098A98zWYnBY@z>

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/misc/optee-os/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
index 416e87b3dd46..8cd73cd071c0 100644
--- a/pkgs/misc/optee-os/default.nix
+++ b/pkgs/misc/optee-os/default.nix
@@ -2,19 +2,20 @@
   dtc,
   fetchFromGitHub,
   lib,
+  nix-update-script,
   nukeReferences,
   pkgsBuildBuild,
   stdenv,
 }:
 
 let
-  defaultVersion = "4.7.0";
+  defaultVersion = "4.11.0";
 
   defaultSrc = fetchFromGitHub {
     owner = "OP-TEE";
     repo = "optee_os";
-    rev = defaultVersion;
-    hash = "sha256-kvp3GDBZtKlephyW+oxHmXnqvCe1jL+PN1i/MCw6SX0=";
+    tag = defaultVersion;
+    hash = "sha256-d/E1FaP7NmSRQyWx9Gly3QjCW31H+xkiB5Ih8u5n00o=";
   };
 
   buildOptee = lib.makeOverridable (
@@ -108,6 +109,8 @@ let
         outputDev = "devkit";
         outputLib = "devkit";
 
+        passthru.updateScript = nix-update-script { };
+
         meta = {
           description = "Trusted Execution Environment for ARM";
           homepage = "https://github.com/OP-TEE/optee_os";
@@ -116,6 +119,7 @@ let
           maintainers = [
             lib.maintainers.jmbaur
             lib.maintainers.tomfitzhenry
+            lib.maintainers.dmfrpro
           ];
         }
         // extraMeta;
