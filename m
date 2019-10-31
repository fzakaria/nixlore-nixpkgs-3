From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] mingw-w64: Patch with master commit so Clang works
Date: Thu, 31 Oct 2019 13:31:27 +0000
Message-ID: <72366.patch.3ca58c70c8e0@nixpkgs.nixlore.dev>
In-Reply-To: <72366@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366/commits/3ca58c70c8e08715fbb9386ba11c0481251b377f
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @mstorsjo in https://github.com/mstorsjo/llvm-mingw/issues/3
for having the answer.
---
 pkgs/os-specific/windows/mingw-w64/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index 76907394b162..87f370c3ca5f 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, windows, fetchurl }:
+{ lib, stdenv, windows, fetchurl, fetchpatch }:
 
 let
   version = "6.0.0";
@@ -23,6 +23,13 @@ in stdenv.mkDerivation {
   buildInputs = [ windows.mingw_w64_headers ];
   dontStrip = true;
   hardeningDisable = [ "stackprotector" "fortify" ];
+  patches = [
+    # Clang support https://github.com/mstorsjo/llvm-mingw/issues/3
+    (fetchpatch {
+      url = "https://github.com/mirror/mingw-w64/commit/25d51481e344be35d93524965309f514486395c0.diff";
+      sha256 = "09rgzyg95kp5sh1zikcjh0h616ni38n8vzf03x6s8hqj07692y4i";
+    })
+  ];
 
   enableParallelBuilding = true;
 
