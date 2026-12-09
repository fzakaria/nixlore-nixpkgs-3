From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] windows.mingw_w64: backport ARM64X patches and enable ARM64X on ARM64EC
Date: Wed, 09 Dec 2026 18:24:57 +0000
Message-ID: <599956.patch.d865cb78d7bf@nixpkgs.nixlore.dev>
In-Reply-To: <599956@nixpkgs.nixlore.dev>
References: <599956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599956/commits/d865cb78d7bff828d38aa127891c95c6c3929dca
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/windows/mingw-w64/default.nix | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index 8a30ed54cc69..59e4ac45ff70 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchpatch2,
   stdenv,
   windows,
   autoreconfHook,
@@ -11,6 +12,22 @@ stdenv.mkDerivation {
   pname = "mingw-w64";
   inherit (mingw_w64_headers) version src meta;
 
+  patches = [
+    # Backport support for ARM64X on aarch64-w64-mingw.
+    (fetchpatch2 {
+      url = "https://github.com/mingw-w64/mingw-w64/commit/86da9a00d2bd0b45b57f6dc278638771a2ee7586.patch?full_index=1";
+      hash = "sha256-X6AVr5s8IkLX4rk2zwZPNSdHakW2fEB7RZNaz9JvMbk=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/mingw-w64/mingw-w64/commit/4363da82f4ae53341c19c80deef80f84e7b19d79.patch?full_index=1";
+      hash = "sha256-EHh76UN0JNMB2zCpF3b6TZT4kGRcAN+3ThpsVZXEkhs=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/mingw-w64/mingw-w64/commit/901eef48e306bc69d9687f3aa3c0629da967a788.patch?full_index=1";
+      hash = "sha256-/IdqJkM9hKBXqnq8h34AjJuLQSOr8PMl0bO/EBr+CQ4=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
@@ -25,10 +42,11 @@ stdenv.mkDerivation {
     (lib.enableFeature stdenv.hostPlatform.isi686 "lib32")
     (lib.enableFeature stdenv.hostPlatform.isx86_64 "lib64")
     (lib.enableFeature stdenv.hostPlatform.isAarch64 "libarm64")
+    (lib.enableFeature stdenv.hostPlatform.isEC "arm64x")
   ];
 
   # For some reason, stripping the archives breaks MinGW for ARM64EC, causing LLD to crash when linking them.
-  dontStrip = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isEC;
+  dontStrip = stdenv.hostPlatform.isEC;
 
   # MinGW has no pthreads of its own; threading goes through the Win32 API
   # declared by these headers. See `threadModel` in
