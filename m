From: "Izuna Seikatsu" <izuna.seikatsu@ccbluex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] liquidlauncher-unwrapped: enable __structuredAttrs
Date: Thu, 01 Oct 2026 16:19:12 +0000
Message-ID: <569083.patch.4ce19f4c0916@nixpkgs.nixlore.dev>
In-Reply-To: <569083@nixpkgs.nixlore.dev>
References: <569083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569083/commits/4ce19f4c0916201c0b83882549d64196d6d45985
X-GitHub-Login: 1zun4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261001161912.nOmOCkwsiIauJLpiwnfccmr3Jab4IW_po2EE66lVW6c@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/liquidlauncher-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix b/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
index 8dab694d61d2..fdc866780e5c 100644
--- a/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
@@ -69,6 +69,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildAndTestSubdir = finalAttrs.cargoRoot;
   cargoHash = "sha256-TGIue9NkgF2X7uDbrhrpyGag2vNdsjzOmLURzVS6Ghw=";
 
+  __structuredAttrs = true;
+
   postPatch = ''
     cp -r ${finalAttrs.node_modules}/node_modules .
     chmod -R +w node_modules
