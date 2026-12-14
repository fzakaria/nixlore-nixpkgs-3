From: "Malpiszonekx4" <55206564+Malpiszonekx4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kilo: reduce size of node_modules derivation
Date: Mon, 14 Dec 2026 18:13:28 +0000
Message-ID: <602420.patch.cf02a95d2eac@nixpkgs.nixlore.dev>
In-Reply-To: <602420@nixpkgs.nixlore.dev>
References: <602420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602420/commits/cf02a95d2eacfc1983244161e1e4c3d1f2cf7bd8
X-GitHub-Login: Malpiszonekx4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214181328.sFPIHn4ofW_UFCxLaP333Miq_x3BxCptQppspVyNzfs@z>

install dependencies only for required packages and target platform
---
 pkgs/by-name/ki/kilo/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kilo/package.nix b/pkgs/by-name/ki/kilo/package.nix
index 528c7db32100..402feefc725f 100644
--- a/pkgs/by-name/ki/kilo/package.nix
+++ b/pkgs/by-name/ki/kilo/package.nix
@@ -47,11 +47,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
       export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
       bun install \
-        --cpu="*" \
+        --cpu="${if stdenvNoCC.hostPlatform.isAarch64 then "arm64" else "x64"}" \
+        --filter './' \
+        --filter './packages/opencode' \
+        --filter './packages/kilo-console' \
         --frozen-lockfile \
         --ignore-scripts \
         --no-progress \
-        --os="*"
+        --os="${if stdenvNoCC.hostPlatform.isLinux then "linux" else "darwin"}"
 
       bun --bun ./nix/scripts/canonicalize-node-modules.ts
       bun --bun ./nix/scripts/normalize-bun-binaries.ts
@@ -70,7 +73,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     dontFixup = true;
 
-    outputHash = "sha256-MKbMWpCK69dgTPz4pMDQ9SwBAkEBlJc+30ufrK73dhg=";
+    outputHash =
+      {
+        x86_64-linux = "sha256-hv/Rp3MI3qOedIc2sz1V6FjrO/74KZjmMPB4+EQyENE=";
+        aarch64-linux = "sha256-HFJXDhec+RA93+8rRFUXg79+OlIgWoUSRHGCcGIdHm8=";
+        aarch64-darwin = "sha256-UwpiZIGfxph83/01fZKIGFunilx8KpbfiKdAWS1QFmI=";
+      }
+      .${stdenvNoCC.hostPlatform.system}
+        or (throw "unsupported system ${stdenvNoCC.hostPlatform.system}");
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
