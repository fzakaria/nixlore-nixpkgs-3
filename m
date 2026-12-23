From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shadps4: 0.21.0 -> 0.22.0
Date: Wed, 23 Dec 2026 23:26:31 +0000
Message-ID: <606698.patch.8a197082b526@nixpkgs.nixlore.dev>
In-Reply-To: <606698@nixpkgs.nixlore.dev>
References: <606698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606698/commits/8a197082b526241b4b923834268be73eb491f146
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shadps4-emu/shadPS4/releases/tag/v.0.22.0
Diff: https://github.com/shadps4-emu/shadPS4/compare/v.0.21.0...v.0.22.0

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/sh/shadps4/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index fdbb10801607..744b73ef3a95 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -62,13 +62,13 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.21.0";
+  version = "0.22.0";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-RY6MJdyY/fAESDp8HusNYLVgZrZNbt1j76I22CZIyoE=";
+    hash = "sha256-sK8VFFEEaT4nEA2RzSC10pIths3IOUL3UW16t1D3Syc=";
 
     postCheckout = ''
       git -C "$out" rev-parse --short=8 HEAD > $out/COMMIT
@@ -110,6 +110,11 @@ clangStdenv.mkDerivation (finalAttrs: {
 
     sed -i '3i #include <cstring>' src/video_core/amdgpu/regs.cpp
     sed -i '/#pragma once/a #include <cstring>' src/video_core/amdgpu/resource.h
+
+    substituteInPlace src/core/libraries/np/np_handler/np_handler_profile.cpp \
+      --replace-fail \
+        "{{\"Authorization\", \"Bearer \" + token}}" \
+        "httplib::Headers{{\"Authorization\", \"Bearer \" + token}}"
   ''
   # The magic_enum range of Opcode stops at GroupAny, but Memtime comes after it.
   # magic-enum >= 0.10.0 rejects named values outside the reflected range.
