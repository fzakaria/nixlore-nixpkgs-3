From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] umbriel: 1.0.0 -> 1.1.0
Date: Sat, 21 Nov 2026 12:32:54 +0000
Message-ID: <591265.patch.6a209282f92c@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/6a209282f92cd7e54489631757bcfbb4a03b7655
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://noctalia.dev/changelogs/umbriel/v1.1.0
---
 pkgs/by-name/um/umbriel/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umbriel/package.nix b/pkgs/by-name/um/umbriel/package.nix
index 29908a2dc8ed..99fb31f0ac39 100644
--- a/pkgs/by-name/um/umbriel/package.nix
+++ b/pkgs/by-name/um/umbriel/package.nix
@@ -31,11 +31,12 @@
   installShellFiles,
   makeBinaryWrapper,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
   nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "umbriel";
-  version = "1.0.0";
+  version = "1.1.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -44,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "noctalia-dev";
     repo = "umbriel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0/aLp/l3SK/QhtxaOtSSCa1pwCbmDiZQZPasCSR9QsI=";
+    hash = "sha256-4lknZohnqxrnUgMvnxrdS9t2eUaJhp6aNgzhd8441Jo=";
   };
 
   nativeBuildInputs = [
@@ -55,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-scanner
     bashInteractive
     installShellFiles
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
