From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.xone: 0.6.0 -> 0.6.2, add changelog link
Date: Wed, 23 Dec 2026 20:10:00 +0000
Message-ID: <606604.patch.c969276dcfe7@nixpkgs.nixlore.dev>
In-Reply-To: <606604@nixpkgs.nixlore.dev>
References: <606604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606604/commits/c969276dcfe7f27e27e68d7730f9324170e6fc66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dlundqvist/xone/releases/tag/v0.6.1
https://github.com/dlundqvist/xone/releases/tag/v0.6.2

Changelog link allows r-ryantm to auto-link changelogs when updating
---
 pkgs/os-specific/linux/xone/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
index e56a1b86d8f7..e36b2c1b8399 100644
--- a/pkgs/os-specific/linux/xone/default.nix
+++ b/pkgs/os-specific/linux/xone/default.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xone";
-  version = "0.6.0";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "dlundqvist";
     repo = "xone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-arvxHaUL+yWB49eBUOlB4JUhpAFCTSdx5QsLqLl7VkY=";
+    hash = "sha256-rBGXDXx3PkuN+qSsl/oWJrqsdaUtoxowxe4OB6w3hFw=";
   };
 
   setSourceRoot = ''
@@ -35,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   installTargets = [ "modules_install" ];
 
   meta = {
+    changelog = "https://github.com/dlundqvist/xone/releases/tag/${finalAttrs.src.tag}";
     description = "Linux kernel driver for Xbox One and Xbox Series X|S accessories";
     homepage = "https://github.com/dlundqvist/xone";
     license = lib.licenses.gpl2Plus;
