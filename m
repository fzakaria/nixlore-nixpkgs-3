From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 2.39.6 -> 2.50.20
Date: Sun, 27 Dec 2026 13:06:20 +0000
Message-ID: <607452.r6521430277@nixpkgs.nixlore.dev>
In-Reply-To: <607452@nixpkgs.nixlore.dev>
References: <607452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607452#pullrequestreview-6521430277
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for splitting it and making the switch to `pnpm deploy`!

The MongoDB breaking change doesn't affect us, 26.11 only has v7.

For the darwin failure, we can take the commit from newer pnpm that fixes the issue. I didn't notice the error mentioned by @wrbbz (`Cannot find module 'zod'`). For less rebuilds, let's not apply this (yet?) to the global `pnpm_12` package and since it works on linux skip that too, only do it on darwin:

```diff
diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 1d4077a6a71f..995793dd6408 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -3,6 +3,7 @@
   lib,
   nixosTests,
   fetchFromGitHub,
+  fetchpatch,
   nodejs,
   pnpm_12,
   fetchPnpmDeps,
@@ -22,6 +23,21 @@ let
       websockets
     ]
   );
+  pnpm =
+    if stdenv.hostPlatform.isDarwin then
+      # TODO: remove once pnpm_12 includes https://github.com/pnpm/pnpm/pull/17757
+      pnpm_12.overrideAttrs (old: {
+        patches = old.patches ++ [
+          (fetchpatch {
+            name = "fix-bin-shims-in-darwin-sandbox.patch";
+            url = "https://github.com/pnpm/pnpm/commit/eb9efbdf93e284df2783efc8249f4fffe6c68664.patch?full_index=1";
+            includes = [ "pnpm/crates/cmd-shim/src/shim/sh.rs" ];
+            hash = "sha256-chQNGtWALr9A/UKdScoJD5REgb95/2Bs5x1FgkdQtP8=";
+          })
+        ];
+      })
+    else
+      pnpm_12;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "n8n";
@@ -36,14 +52,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_12;
+    inherit pnpm;
     fetcherVersion = 5;
     hash = "sha256-gGRgGwYWcrKzbmXaXxbnr0O6U4+hSBDfstDqOHa5EgQ=";
   };
 
   nativeBuildInputs = [
     pnpmConfigHook
-    pnpm_12
+    pnpm
     python3 # required to build sqlite3 bindings
     node-gyp # required to build sqlite3 bindings
     makeWrapper
```

Once this is backported, we can close #574377, #580506, #581360, #588125 and #600824.
