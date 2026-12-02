From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] wahay: unbreak on darwin
Date: Wed, 02 Dec 2026 06:49:19 +0000
Message-ID: <596451.patch.0dc3e1f73356@nixpkgs.nixlore.dev>
In-Reply-To: <596451@nixpkgs.nixlore.dev>
References: <596451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596451/commits/0dc3e1f7335674cc55cd547f4a194e3e8efc63d0
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/wa/wahay/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
index 998353b16442..583a9895be28 100644
--- a/pkgs/by-name/wa/wahay/package.nix
+++ b/pkgs/by-name/wa/wahay/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchFromGitHub,
   gnumake,
@@ -19,7 +18,7 @@ buildGoModule (finalAttrs: {
   pname = "wahay";
   version = "0.2";
 
-  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "digitalautonomy";
@@ -46,8 +45,8 @@ buildGoModule (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  # Avoid Git invocation: Remove assignments starting with ‘$(shell git’
   postPatch = ''
-    # Avoid Git invocation: Remove assignments starting with ‘$(shell git’
     sed -E -i \
       -e '/^\w+\s*[+:]?=\s*\$\(shell\s+git\>/d' \
       Makefile
@@ -61,6 +60,20 @@ buildGoModule (finalAttrs: {
     runHook postBuild
   '';
 
+  preCheck = ''
+    substituteInPlace hosting/{certificate,servers,service}_test.go \
+      --replace-fail \
+        /tmp/wahay \
+        "$TMPDIR/wahay"
+  ''
+  # Matches upstream regex: `^mkdir [/\\]tmp[/\\]wahay[/\\]...`
+  + ''
+    substituteInPlace hosting/service_test.go \
+      --replace-fail \
+        '[/\\]tmp[/\\]wahay' \
+        "$TMPDIR/wahay"
+  '';
+
   checkPhase = ''
     runHook preCheck
     make test
@@ -90,7 +103,6 @@ buildGoModule (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Decentralized encrypted conference call application";
     homepage = "https://wahay.org/";
     license = lib.licenses.gpl3Plus;
