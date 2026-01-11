From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] amethyst-mod-manager: enable umu-launcher on aarch64
Date: Sun, 11 Jan 2026 05:18:55 +0000
Message-ID: <478929.patch.3b610f729d73@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/3b610f729d7384b9f144edd9dad4ab5fb9f0d6ff
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amethyst-mod-manager/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index 0bfc861b259b..1fa7a36a4092 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -27,7 +27,7 @@
   xdg-utils,
   withLoot ? true,
   withMe3 ? !stdenv.hostPlatform.isAarch64,
-  withUmu ? !stdenv.hostPlatform.isAarch64,
+  withUmu ? true,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
