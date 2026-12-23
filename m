From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telepresence2: 2.33.3 -> 2.35.0
Date: Wed, 23 Dec 2026 06:39:30 +0000
Message-ID: <606294.patch.1604d22b3d7e@nixpkgs.nixlore.dev>
In-Reply-To: <606294@nixpkgs.nixlore.dev>
References: <606294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606294/commits/1604d22b3d7eb0ac8f24544d680a1a9402571aff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telepresence2/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/te/telepresence2/package.nix b/pkgs/by-name/te/telepresence2/package.nix
index f325be81d938..1a808510d86d 100644
--- a/pkgs/by-name/te/telepresence2/package.nix
+++ b/pkgs/by-name/te/telepresence2/package.nix
@@ -22,7 +22,7 @@ let
 in
 buildGoModule rec {
   pname = "telepresence2";
-  version = "2.33.3";
+  version = "2.35.0";
 
   __structuredAttrs = true;
 
@@ -30,7 +30,7 @@ buildGoModule rec {
     owner = "telepresenceio";
     repo = "telepresence";
     rev = "v${version}";
-    hash = "sha256-ycOD+b2eCVux5vsYLgAdqsuQ5cs54+5LB2bj8pmMchg=";
+    hash = "sha256-s+YdkKh8bOMhgX9niyRAjleAQCoRKrr8zc67O3rjZR0=";
   };
 
   nativeBuildInputs = [
@@ -38,7 +38,7 @@ buildGoModule rec {
   ];
 
   # the fuseftp file system is linked into the binary and requires CGO (libfuse)
-  # ref: https://github.com/telepresenceio/telepresence/blob/v2.33.3/build-aux/main.mk#L38-L43
+  # ref: https://github.com/telepresenceio/telepresence/blob/v2.35.0/build-aux/main.mk#L38-L43
   buildInputs = [
     # cgofuse uses the fuse2 header locations on darwin
     (if stdenv.hostPlatform.isDarwin then (macfuse-stubs.override { isFuse3 = false; }) else fuse3)
@@ -53,15 +53,15 @@ buildGoModule rec {
     cp ${k8sDefsJson} charts/telepresence-oss/k8s-defs.json
   '';
 
-  vendorHash = "sha256-be6WFY/kB1thjEWMl/N27BiNFY0BLVhgmfld8nMlEqg=";
+  vendorHash = "sha256-l/CgPGT4AOr6KpHRELXmataz5plj4q+7I086muSs6+0=";
 
   # required for the encoding/json/v2 and encoding/json/jsontext imports,
   # which are still experimental in Go 1.26
-  # ref: https://github.com/telepresenceio/telepresence/blob/v2.33.3/build-aux/main.mk#L33
+  # ref: https://github.com/telepresenceio/telepresence/blob/v2.35.0/build-aux/main.mk#L33
   env.GOEXPERIMENT = "jsonv2";
 
   # ldflags copied from Makefile
-  # ref: https://github.com/telepresenceio/telepresence/blob/v2.33.3/build-aux/main.mk#L240-L243
+  # ref: https://github.com/telepresenceio/telepresence/blob/v2.35.0/build-aux/main.mk#L240-L243
   ldflags = [
     "-s"
     "-w"
