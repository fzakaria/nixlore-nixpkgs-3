From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] renovate: cleanup
Date: Sun, 06 Dec 2026 11:24:30 +0000
Message-ID: <598285.patch.177c3310a10e@nixpkgs.nixlore.dev>
In-Reply-To: <598285@nixpkgs.nixlore.dev>
References: <598285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598285/commits/177c3310a10e719dfdb4843e121fc3260c16cab5
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206112430.Z05gCkiAVW1SWShMphvFLHwUr-fE73jeS9JpcaWuKoY@z>

COREPACK_ENABLE_STRICT is no longer needed.
Move nodejs version relaxing to postPatch, where it belongs.
---
 pkgs/by-name/re/renovate/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index 0e67f69d7421..e1cddbd0afe2 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace package.json \
       --replace-fail "0.0.0-semantic-release" "${finalAttrs.version}"
+
+    # relax nodejs version
+    yq '.engines.node = "${nodejs.version}"' -i package.json
   '';
 
   nativeBuildInputs = [
@@ -63,18 +66,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OPFBZau9827ys8GBZf2yjF9yupZiqvaou+75b6ewsRM=";
   };
 
-  env.COREPACK_ENABLE_STRICT = 0;
-
-  buildPhase = ''
-    runHook preBuild
-
-    # relax nodejs version
-    yq '.engines.node = "${nodejs.version}"' -i package.json
-  ''
   # pnpm install gets run with --ignore-scripts so we need to manually build native dependencies (e.g. re2)
   # Keep https://github.com/renovatebot/renovate/blob/main/pnpm-workspace.yaml#L9 in mind when updating,
   # new native dependencies could bloat up binary size.
-  + ''
+  buildPhase = ''
+    runHook preBuild
+
     pnpm rebuild
     pnpm build
     pnpm prune --prod --ignore-scripts
