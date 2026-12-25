From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] obs-studio: skip plugins that fail to evaluate in tests.wrapped
Date: Fri, 25 Dec 2026 11:31:06 +0000
Message-ID: <607192.patch.8cefa6afe9f2@nixpkgs.nixlore.dev>
In-Reply-To: <607192@nixpkgs.nixlore.dev>
References: <607192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607192/commits/8cefa6afe9f2c4517422e3f4496ee891acf05b8b
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ob/obs-studio/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio/package.nix b/pkgs/by-name/ob/obs-studio/package.nix
index 905fc2e49f0a..81e4d08c09a3 100644
--- a/pkgs/by-name/ob/obs-studio/package.nix
+++ b/pkgs/by-name/ob/obs-studio/package.nix
@@ -355,9 +355,13 @@ stdenv.mkDerivation (finalAttrs: {
       # Every plugin for this platform
       wrapped = finalAttrs.finalPackage.withPlugins (
         plugins:
-        lib.filter (plugin: lib.isDerivation plugin && lib.meta.availableOn stdenv.hostPlatform plugin) (
-          lib.attrValues plugins
-        )
+        lib.filter (
+          plugin:
+          lib.isDerivation plugin
+          && lib.meta.availableOn stdenv.hostPlatform plugin
+          # skips plugins with unfree dependencies, e.g. distroav
+          && (builtins.tryEval plugin.outPath).success
+        ) (lib.attrValues plugins)
       );
     };
   };
