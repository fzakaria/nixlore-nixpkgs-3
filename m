From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vvenc: unbundle nlohmann_json
Date: Sun, 27 Dec 2026 00:58:28 +0000
Message-ID: <607837.patch.5d6a9fdf63d7@nixpkgs.nixlore.dev>
In-Reply-To: <607837@nixpkgs.nixlore.dev>
References: <607837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607837/commits/5d6a9fdf63d71a2289862a2a906c10d1b46085ea
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vvenc includes a bundled copy of nlohmann_json. The derivation currently
sets the VVENC_ENABLE_THIRDPARTY_JSON CMake option to true, which forces
use of the bundled copy. Instead, set it to SYSTEM to use nlohmann_json
from Nixpkgs.

This also happens to fix the build on aarch64-darwin as the bundled copy
of nlohmann_json generates deprecation warnings, which are treated as
errors [1].

[1]: https://hydra.nixos.org/build/358382724/step/1/log
---
 pkgs/by-name/vv/vvenc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vv/vvenc/package.nix b/pkgs/by-name/vv/vvenc/package.nix
index 26bfc35248a0..7a5778120e61 100644
--- a/pkgs/by-name/vv/vvenc/package.nix
+++ b/pkgs/by-name/vv/vvenc/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "VVENC_INSTALL_FULLFEATURE_APP" true)
-    (lib.cmakeBool "VVENC_ENABLE_THIRDPARTY_JSON" true)
+    "-DVVENC_ENABLE_THIRDPARTY_JSON=SYSTEM"
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
