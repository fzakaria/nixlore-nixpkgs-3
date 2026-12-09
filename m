From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bb-launcher: drop vulkan-loader LD_LIBRARY_PATH workaround
Date: Wed, 09 Dec 2026 15:08:03 +0000
Message-ID: <599872.patch.1b5594425541@nixpkgs.nixlore.dev>
In-Reply-To: <599872@nixpkgs.nixlore.dev>
References: <599872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599872/commits/1b559442554105f621c65a4677cdbecabbf3fb79
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vulkan-volk now dlopen()s libvulkan by store path, so the wrapper's
LD_LIBRARY_PATH entry is no longer needed.
---
 pkgs/by-name/bb/bb-launcher/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/bb/bb-launcher/package.nix b/pkgs/by-name/bb/bb-launcher/package.nix
index 7d9f9edc77f8..dc693ca6d2ec 100644
--- a/pkgs/by-name/bb/bb-launcher/package.nix
+++ b/pkgs/by-name/bb/bb-launcher/package.nix
@@ -14,7 +14,6 @@
   sdl3,
   toml11,
   vulkan-headers,
-  vulkan-loader,
   vulkan-volk,
   zarchive,
   zstd,
@@ -97,14 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_WEBENGINE" true)
   ];
 
-  # volk dlopens the loader at runtime
-  qtWrapperArgs = [
-    "--prefix"
-    "LD_LIBRARY_PATH"
-    ":"
-    (lib.makeLibraryPath [ vulkan-loader ])
-  ];
-
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
