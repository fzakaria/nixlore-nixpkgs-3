From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libvpx: reorder options to avoid *-linux rebuilds
Date: Tue, 15 Dec 2026 11:22:43 +0000
Message-ID: <602731.patch.df3a05640b13@nixpkgs.nixlore.dev>
In-Reply-To: <602731@nixpkgs.nixlore.dev>
References: <602731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602731/commits/df3a05640b135dcf3064eed5b82021d7ea5a9568
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's save.  We can prettify later again.
---
 pkgs/by-name/li/libvpx/package.nix | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libvpx/package.nix b/pkgs/by-name/li/libvpx/package.nix
index 0ede3abf059c..ee490197ab72 100644
--- a/pkgs/by-name/li/libvpx/package.nix
+++ b/pkgs/by-name/li/libvpx/package.nix
@@ -208,6 +208,20 @@ stdenv.mkDerivation (finalAttrs: {
     (enableFeature realtimeOnlySupport "realtime-only")
     (enableFeature ontheflyBitpackingSupport "onthefly-bitpacking")
     (enableFeature errorConcealmentSupport "error-concealment")
+  ]
+  # Shared libraries are only supported on ELF platforms
+  ++ (
+    if isDarwin || isCygwin then
+      [
+        "--enable-static"
+        "--disable-shared"
+      ]
+    else
+      [
+        "--enable-shared"
+      ]
+  )
+  ++ [
     (enableFeature smallSupport "small")
     (enableFeature postprocVisualizerSupport "postproc-visualizer")
     (enableFeature unitTestsSupport "unit-tests")
@@ -226,18 +240,6 @@ stdenv.mkDerivation (finalAttrs: {
       experimentalSpatialSvcSupport || experimentalFpMbStatsSupport || experimentalEmulateHardwareSupport
     ) "experimental")
   ]
-  # Shared libraries are only supported on ELF platforms
-  ++ (
-    if isDarwin || isCygwin then
-      [
-        "--enable-static"
-        "--disable-shared"
-      ]
-    else
-      [
-        "--enable-shared"
-      ]
-  )
   ++ optional (target != null) "--target=${target}"
   ++ optional (target != null && isCygwin) "--enable-static-msvcrt"
   # Experimental features
