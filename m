From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numcodecs: Fix avx2 meson flag function
Date: Wed, 30 Dec 2026 22:10:05 +0000
Message-ID: <609589.patch.764fe59f1cf2@nixpkgs.nixlore.dev>
In-Reply-To: <609589@nixpkgs.nixlore.dev>
References: <609589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609589/commits/764fe59f1cf2e5b6428d670fddf298d128090b57
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous environment variable in 1.16.5 was
`DISABLE_NUMCODECS_AVX2`. The same boolean was converted to an enable
meson flag. Also, since all avx2 supporting platforms should be x86, the
boolean can be simplified.
---
 pkgs/development/python-modules/numcodecs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
index a9f52d80bf19..cb17ae77522c 100644
--- a/pkgs/development/python-modules/numcodecs/default.nix
+++ b/pkgs/development/python-modules/numcodecs/default.nix
@@ -78,7 +78,7 @@ buildPythonPackage (finalAttrs: {
     zstd
   ];
   mesonFlags = [
-    (lib.mesonBool "avx2" (stdenv.hostPlatform.isx86 && !stdenv.hostPlatform.avx2Support))
+    (lib.mesonEnable "avx2" stdenv.hostPlatform.avx2Support)
   ]
   ++ map (feat: lib.mesonOption "system_${feat}" "enabled") [
     "blosc"
