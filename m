From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jolt-physics: fix Darwin build
Date: Sun, 20 Dec 2026 20:34:33 +0000
Message-ID: <605195.patch.1478c23e7a1f@nixpkgs.nixlore.dev>
In-Reply-To: <605195@nixpkgs.nixlore.dev>
References: <605195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605195/commits/1478c23e7a1f4a6bc260485caa55d4d0ccad0286
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jolt-physics/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/jo/jolt-physics/package.nix b/pkgs/by-name/jo/jolt-physics/package.nix
index ccaa6e420a84..f25171ad89f1 100644
--- a/pkgs/by-name/jo/jolt-physics/package.nix
+++ b/pkgs/by-name/jo/jolt-physics/package.nix
@@ -26,6 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  # Metal requires Apple's proprietary shader compiler.
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeBool "JPH_USE_MTL" false)
+    # Without Metal, UnitTests needs an explicit CoreFoundation link for CFBundle.
+    (lib.cmakeFeature "CMAKE_EXE_LINKER_FLAGS" "-framework CoreFoundation")
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
