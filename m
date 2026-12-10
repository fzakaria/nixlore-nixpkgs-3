From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mautrix-whatsapp: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:52 +0000
Message-ID: <600133.patch.702c7ae0c419@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/702c7ae0c419ce7033204aa02b369d1f0ecfad7e
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is now checked with versionCheckHook instead of passthru.tests.version.
---
 pkgs/by-name/ma/mautrix-whatsapp/package.nix | 48 ++++----------------
 1 file changed, 8 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index 0e8df165bfc7..92ca99ab0d33 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -1,53 +1,22 @@
 {
   lib,
-  nix-update-script,
-  buildGoModule,
-  fetchFromGitHub,
-  testers,
-  mautrix-whatsapp,
-  olm,
-  # This option enables the use of an experimental pure-Go implementation of
-  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
-  # is not recommended by the mautrix developers, but they are interested in
-  # people trying it out in non-production-critical environments and reporting
-  # any issues they run into.
-  withGoolm ? false,
+  mkMautrixBridge,
+  # Use goolm, the pure-Go implementation of the Olm protocol, for end-to-end
+  # encryption. goolm is the default upstream since December 2026; set this to
+  # false to use libolm instead.
+  withGoolm ? true,
 }:
 
-buildGoModule (finalAttrs: {
+mkMautrixBridge (finalAttrs: {
   pname = "mautrix-whatsapp";
   version = "26.11";
   tag = "v0.2611.0";
-
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "whatsapp";
-    inherit (finalAttrs) tag;
-    hash = "sha256-mu2ZnyPHf5ej+lsDnxfa+kYGoBWmV1Oju0E1yLerkI8=";
-  };
-
-  buildInputs = lib.optional (!withGoolm) olm;
-  tags = lib.optional withGoolm "goolm";
-
+  hash = "sha256-mu2ZnyPHf5ej+lsDnxfa+kYGoBWmV1Oju0E1yLerkI8=";
   vendorHash = "sha256-QRtDB7doOsmPDXX7jbzjX5Ah3ZO9Hh+r6QT8G2NI67s=";
 
-  ldflags = [
-    "-s"
-    "-w"
-    "-X"
-    "main.Tag=${finalAttrs.tag}"
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = mautrix-whatsapp;
-      version = "v${finalAttrs.version}";
-    };
-  };
+  inherit withGoolm;
 
   meta = {
-    homepage = "https://github.com/mautrix/whatsapp";
     description = "Matrix-WhatsApp puppeting bridge";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
@@ -57,6 +26,5 @@ buildGoModule (finalAttrs: {
       SchweGELBin
       logn
     ];
-    mainProgram = "mautrix-whatsapp";
   };
 })
