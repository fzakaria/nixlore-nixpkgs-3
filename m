From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] telepresence2: 2.33.3 -> 2.35.1
Date: Mon, 14 Dec 2026 10:59:24 +0000
Message-ID: <602280.patch.f3f80b59d7ab@nixpkgs.nixlore.dev>
In-Reply-To: <602280@nixpkgs.nixlore.dev>
References: <602280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602280/commits/f3f80b59d7abe63db53fae02fa8d05a80708a042
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/telepresenceio/telepresence/releases/tag/v2.35.1
Diff: https://github.com/telepresenceio/telepresence/compare/v2.33.3...v2.35.1

Also bump the kubernetes JSON schema to v1.37.2 to match the
k8s.io/client-go version in go.mod, and fix the build-aux/main.mk
references in the comments, which pointed at the wrong lines.

Assisted-by: Claude Code (Claude Fable 5.2, Claude Opus 5.5)
---
 pkgs/by-name/te/telepresence2/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/te/telepresence2/package.nix b/pkgs/by-name/te/telepresence2/package.nix
index f325be81d938..d3cac409801f 100644
--- a/pkgs/by-name/te/telepresence2/package.nix
+++ b/pkgs/by-name/te/telepresence2/package.nix
@@ -14,15 +14,15 @@
 }:
 
 let
-  k8sVersion = "v1.36.2";
+  k8sVersion = "v1.37.2";
   k8sDefsJson = fetchurl {
     url = "https://raw.githubusercontent.com/yannh/kubernetes-json-schema/master/${k8sVersion}-standalone/_definitions.json";
-    hash = "sha256-qemM3GqwmYDyO16Yel8R0OwfyDgYfvuS80fM847Y/WU=";
+    hash = "sha256-4dIv1KJGlqSO1iy8X6zTmz/2QpP4YFsNxuffDzLtDEA=";
   };
 in
 buildGoModule rec {
   pname = "telepresence2";
-  version = "2.33.3";
+  version = "2.35.1";
 
   __structuredAttrs = true;
 
@@ -30,7 +30,7 @@ buildGoModule rec {
     owner = "telepresenceio";
     repo = "telepresence";
     rev = "v${version}";
-    hash = "sha256-ycOD+b2eCVux5vsYLgAdqsuQ5cs54+5LB2bj8pmMchg=";
+    hash = "sha256-DIqipDvp2ELx264n3sOVxOtZIZcxp/V/1pLcO9rs9J4=";
   };
 
   nativeBuildInputs = [
@@ -38,7 +38,7 @@ buildGoModule rec {
   ];
 
   # the fuseftp file system is linked into the binary and requires CGO (libfuse)
-  # ref: https://github.com/telepresenceio/telepresence/blob/v2.33.3/build-aux/main.mk#L38-L43
+  # ref: https://github.com/telepresenceio/telepresence/blob/v2.35.1/build-aux/main.mk#L37-L42
   buildInputs = [
     # cgofuse uses the fuse2 header locations on darwin
     (if stdenv.hostPlatform.isDarwin then (macfuse-stubs.override { isFuse3 = false; }) else fuse3)
@@ -53,15 +53,14 @@ buildGoModule rec {
     cp ${k8sDefsJson} charts/telepresence-oss/k8s-defs.json
   '';
 
-  vendorHash = "sha256-be6WFY/kB1thjEWMl/N27BiNFY0BLVhgmfld8nMlEqg=";
+  vendorHash = "sha256-K6VKr1wF6ZYUl2GXYw9Jt7IS+HHiqiDI0PiL4qCxegw=";
 
   # required for the encoding/json/v2 and encoding/json/jsontext imports,
-  # which are still experimental in Go 1.26
-  # ref: https://github.com/telepresenceio/telepresence/blob/v2.33.3/build-aux/main.mk#L33
+  # which are still behind the jsonv2 experiment in Go 1.27
   env.GOEXPERIMENT = "jsonv2";
 
   # ldflags copied from Makefile
-  # ref: https://github.com/telepresenceio/telepresence/blob/v2.33.3/build-aux/main.mk#L240-L243
+  # ref: https://github.com/telepresenceio/telepresence/blob/v2.35.1/build-aux/main.mk#L253
   ldflags = [
     "-s"
     "-w"
