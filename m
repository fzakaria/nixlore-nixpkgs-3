From: "Flaviu Tamas" <me@flaviutamas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] libmad: fix CMake configuration on armv7l
Date: Thu, 24 Dec 2026 09:42:31 +0000
Message-ID: <606832.patch.0f6cb8eddcac@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/0f6cb8eddcac62d67153096fee88aa4482806fc2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094231.LTvqTxbZXdBznJKQa0XyO6783LUOS733ATN0edmaBTM@z>

Otherwise, it fails with

    -- Optimizing for accuracy over speed.
    -- Using ARM fixed point math
    CMake Error at CMakeLists.txt:86 (if):
      if given arguments:

        "ASO" "and" "FALSE"

      Unknown arguments specified

    separate-debug-info: copying patched source files to /nix/store/yw2ls1gqwbz5w1a9mclvqik7lnbwrvpw-gstreamer-armv7l-unknown-linux-gnueabihf-1.28.9-debug/src/overlay...
    -- Configuring incomplete, errors occurred!

Test with `nix-build --no-out-link -A pkgsCross.armv7l-hf-multiplatform.libmad`

(cherry picked from commit 436db77320cfd616bec1931392f978886d7e9ab9)
---
 pkgs/by-name/li/libmad/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libmad/package.nix b/pkgs/by-name/li/libmad/package.nix
index 98a437f470c0..0edf288f7540 100644
--- a/pkgs/by-name/li/libmad/package.nix
+++ b/pkgs/by-name/li/libmad/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromCodeberg,
+  fetchpatch,
   cmake,
   ninja,
   testers,
@@ -26,6 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-zfjfP5xiijRTVaYauVTY6Pwsq4XhjYMpHZ/aH0e5Tds=";
   };
 
+  patches = [
+    # Fix CMake configuration on 32-bit ARM.
+    (fetchpatch {
+      url = "https://codeberg.org/tenacityteam/libmad/commit/9dd96b40c5caf76fd1c6ef9dcc80ba330eb57a79.patch";
+      hash = "sha256-j6x9ivcw/kdr5Y8jXg38noLL95QgZoD/zBnYUfJSuC8=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
