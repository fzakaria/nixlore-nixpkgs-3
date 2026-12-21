From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lsfg-vk{-ui}: add update script
Date: Mon, 21 Dec 2026 20:22:25 +0000
Message-ID: <605692.patch.4b96c8c46d08@nixpkgs.nixlore.dev>
In-Reply-To: <605692@nixpkgs.nixlore.dev>
References: <605692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605692/commits/4b96c8c46d0856b7e48930ebf5e04a65e3804586
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221202225.KYjkhlZNL_TiixOrBYrtEMy3CZmOfgYzSufAIednDJU@z>

---
 pkgs/by-name/ls/lsfg-vk-ui/package.nix | 3 +++
 pkgs/by-name/ls/lsfg-vk/package.nix    | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/by-name/ls/lsfg-vk-ui/package.nix b/pkgs/by-name/ls/lsfg-vk-ui/package.nix
index d6adede25992..0c6bbe758e0f 100644
--- a/pkgs/by-name/ls/lsfg-vk-ui/package.nix
+++ b/pkgs/by-name/ls/lsfg-vk-ui/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchgit,
   cmake,
+  gitUpdater,
   qt6,
 }:
 
@@ -33,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
+  passthru.updateScript = gitUpdater { ignoredVersions = "rc"; };
+
   meta = {
     description = "Graphical configuration interface for lsfg-vk";
     homepage = "https://lsfg-vk.dev/";
diff --git a/pkgs/by-name/ls/lsfg-vk/package.nix b/pkgs/by-name/ls/lsfg-vk/package.nix
index 9ecd8487d175..9b6fa9d0ce85 100644
--- a/pkgs/by-name/ls/lsfg-vk/package.nix
+++ b/pkgs/by-name/ls/lsfg-vk/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchgit,
   cmake,
+  gitUpdater,
   vulkan-headers,
   vulkan-loader,
 }:
@@ -41,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
+  passthru.updateScript = gitUpdater { ignoredVersions = "rc"; };
+
   meta = {
     description = "Vulkan layer for frame generation (Requires owning Lossless Scaling)";
     homepage = "https://lsfg-vk.dev/";
