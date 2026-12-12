From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] libvpx: avoid spaces in configureFlags for darwin/cygwin
Date: Sat, 12 Dec 2026 15:20:37 +0000
Message-ID: <601400.patch.e1936d3c569a@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e1936d3c569aeca41a49d6799b7c88b65669b931
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152037.kJ-Y70yw3xwZOYIRiSDDsCMj0DlfzaTAx_hh3eOFBcw@z>

Surprisingly, this didn't break the (Darwin) build, but

```
configureFlags: ... --enable-static\ --disable-shared ...
...
./configure: line 450: __disable_shared: command not found
```
---
 pkgs/by-name/li/libvpx/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libvpx/package.nix b/pkgs/by-name/li/libvpx/package.nix
index 9e5e4e5ae749..0ede3abf059c 100644
--- a/pkgs/by-name/li/libvpx/package.nix
+++ b/pkgs/by-name/li/libvpx/package.nix
@@ -208,8 +208,6 @@ stdenv.mkDerivation (finalAttrs: {
     (enableFeature realtimeOnlySupport "realtime-only")
     (enableFeature ontheflyBitpackingSupport "onthefly-bitpacking")
     (enableFeature errorConcealmentSupport "error-concealment")
-    # Shared libraries are only supported on ELF platforms
-    (if isDarwin || isCygwin then "--enable-static --disable-shared" else "--enable-shared")
     (enableFeature smallSupport "small")
     (enableFeature postprocVisualizerSupport "postproc-visualizer")
     (enableFeature unitTestsSupport "unit-tests")
@@ -228,6 +226,18 @@ stdenv.mkDerivation (finalAttrs: {
       experimentalSpatialSvcSupport || experimentalFpMbStatsSupport || experimentalEmulateHardwareSupport
     ) "experimental")
   ]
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
   ++ optional (target != null) "--target=${target}"
   ++ optional (target != null && isCygwin) "--enable-static-msvcrt"
   # Experimental features
