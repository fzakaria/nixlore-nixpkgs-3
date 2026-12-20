From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] amethyst-mod-manager: enable umu-launcher on aarch64
Date: Sun, 20 Dec 2026 20:18:36 +0000
Message-ID: <605185.patch.3ca9c7b74200@nixpkgs.nixlore.dev>
In-Reply-To: <605185@nixpkgs.nixlore.dev>
References: <605185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605185/commits/3ca9c7b742002edd7da26ea818729bfbae293cff
X-GitHub-Login: keenanweaver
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
