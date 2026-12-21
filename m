From: "DrymarchonShaun" <40149778+drymarchonshaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] millennium: make typescript-deps more reproducible
Date: Mon, 21 Dec 2026 19:13:39 +0000
Message-ID: <605658.patch.aa9ec77a073b@nixpkgs.nixlore.dev>
In-Reply-To: <605658@nixpkgs.nixlore.dev>
References: <605658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605658/commits/aa9ec77a073b0ca5f43013e4547370dd96902169
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (Claude Sonnet 5.5)
(cherry picked from commit 4ebff3ed283355c3a762dd0d730984806bc9f0cc)
---
 pkgs/by-name/mi/millennium/package.nix | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
index 60396435ed2e..422d1e2223b6 100644
--- a/pkgs/by-name/mi/millennium/package.nix
+++ b/pkgs/by-name/mi/millennium/package.nix
@@ -69,29 +69,26 @@ stdenv.mkDerivation (finalAttrs: {
       bun
     ];
 
+    dontFixup = true;
+
     buildPhase = ''
       bun install  --frozen-lockfile \
         --ignore-scripts \
         --no-progress \
-        --os="*" \
-        --cpu="*"
-
-      (cd ttc && bun node_modules/.bin/rollup -c)
+        --linker=hoisted \
+        --os=linux \
+        --cpu=x64
     '';
 
     installPhase = ''
-      mkdir -p $out
-      for dir in "./." "ttc"  "sdk" "frontend"; do
-          mkdir -p "$out/src/typescript/$dir"
-          cp -r "$dir/node_modules" "$out/src/typescript/$dir/node_modules"
-      done
-
-      cp -r "ttc/dist" "$out/src/typescript/ttc/dist"
+      mkdir -p $out/src/typescript
+      find . -name node_modules -type d -prune \
+        -exec cp -r --parents -t $out/src/typescript {} +
     '';
 
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-HrgEEmrBjirAkOv6v2qe3XWsNlNuCUOTbOkUfUuCRP4=";
+    outputHash = "sha256-YcjAZViriKVFePLq8BTdsdCnWxVlJpRW3CJlUJoki+g=";
   };
 
   cargoRoot = "src/instrumentation/loopback";
@@ -123,9 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
                    '#define MILLENNIUM_DEFAULT_LIBRARY_DIR "${placeholder "out"}/lib"'
 
      cp -r ${finalAttrs.typescript-deps}/src .
-     chmod -R u+w src/typescript/ttc/dist
 
-     patchShebangs src/typescript/node_modules
+     patchShebangs src/typescript/node_modules src/typescript/ttc/node_modules
      for dir in "ttc/" "sdk/" "frontend/"; do
          (cd "src/typescript/$dir" && bun run build)
      done
