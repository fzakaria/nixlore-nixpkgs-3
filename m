From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ldd: add meta derivation
Date: Sat, 27 Oct 2018 21:38:48 +0000
Message-ID: <49311.patch.dca32b781854@nixpkgs.nixlore.dev>
In-Reply-To: <49311@nixpkgs.nixlore.dev>
References: <49311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49311/commits/dca32b78185450db873001c98e69283f83426924
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ldd corresponds to the ldd command on most linux systems. Right now we
have two implementations of it in glibc & musl. This should handle
both of those cases.
---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fdeed352907..8ea562d8164b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9739,6 +9739,12 @@ with pkgs;
 
   libcCross = assert stdenv.targetPlatform != stdenv.buildPlatform; libcCrossChooser stdenv.targetPlatform.libc;
 
+  ldd = {
+    "glibc" = glibc;
+    "musl" = musl;
+  }.${stdenv.hostPlatform.libc} or (throw
+    "Cannot find a ldd implementation for ${stdenv.targetPlatform.libc}");
+
   # Only supported on Linux, using glibc
   glibcLocales = if stdenv.hostPlatform.libc == "glibc" then callPackage ../development/libraries/glibc/locales.nix { } else null;
 
