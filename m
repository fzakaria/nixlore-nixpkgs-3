From: "ikv-ops" <318272516+ikv-ops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjxl: enable AVX-512
Date: Mon, 28 Dec 2026 12:50:45 +0000
Message-ID: <608462.patch.98b1f8bed564@nixpkgs.nixlore.dev>
In-Reply-To: <608462@nixpkgs.nixlore.dev>
References: <608462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608462/commits/98b1f8bed564cc6db5aaef7dab54f4759c6a6315
X-GitHub-Login: ikv-ops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjxl/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libjxl/package.nix b/pkgs/by-name/li/libjxl/package.nix
index d74bdc3d896f..5da78303f096 100644
--- a/pkgs/by-name/li/libjxl/package.nix
+++ b/pkgs/by-name/li/libjxl/package.nix
@@ -128,6 +128,10 @@ stdenv.mkDerivation (finalAttrs: {
     # * the `gdk-pixbuf` one, which allows applications like `eog` to load jpeg-xl files
     "-DJPEGXL_ENABLE_PLUGINS=ON"
   ]
+  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+    "-DJPEGXL_ENABLE_HWY_AVX3=ON"
+    "-DJPEGXL_ENABLE_HWY_AVX3_ZEN4=ON"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isStatic [
     "-DJPEGXL_STATIC=ON"
   ]
