From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Thu, 24 Dec 2026 02:02:27 +0000
Message-ID: <531657.c8016946721@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#issuecomment-8016946721
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After reverting immich to 3.4.3 and applying the following diff, I can't reproduce the error you mentioned :o

Sorry, I forgot to mention that I also updated pnpm to v12:
```diff
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index ea63e9393add..af9607017a71 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -2,9 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  pnpm_11,
+  fetchPnpmCache,
+  pnpmCacheConfigHook,
+  pnpm_12,
   python3,
   nodejs,
   node-gyp,
@@ -39,7 +39,7 @@
   buildPackages,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_12;
 
   esbuild' = buildPackages.esbuild.override {
     buildGoModule =
@@ -124,11 +124,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-VRvivPBG5gx8EoJo5wVnWssHW7NoGYAgotaezHrGM5k=";
   };
 
-  pnpmDeps = fetchPnpmDeps {
+  mitmCache = fetchPnpmCache {
     inherit (finalAttrs) pname version src;
-    inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-dDGolfTZ8sa/MXsjcVEYxaBV5DRAdmMukAMDw9qvEj4=";
+    hash = "sha256-Hihv1smKnbYjqyiiOzMsrHiK7Cu5hsvEoA98R0kZGEU=";
   };
 
   postPatch = ''
@@ -141,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     extism-js
     nodejs
     pkg-config
-    pnpmConfigHook
+    pnpmCacheConfigHook
     pnpm
     python3
     makeWrapper
```

> Actually, should we just add fetcherVersion right now? Who knows, maybe registry.npmjs.org will switch to Zstandard at some point and pnpm is going to expect those in the future.

Hm, it would make it less confusing if/when we have to introduce versioning in the future, so it might make sense yeah. No strong opinion either way.

> In general, a frozen lockfile installation should never need packuments, but perhaps we could add support for them either using an extra flag or by introducing fetcherVersion in the future.

I just want to make sure this approach is scalable in case we do need to support them in the future. I saw some `Accept` header stuff in the `prefetch-npm-deps` implementation and got scared, but it seems like "corgiDoc" is a subset of "fullDoc", so we can just cache "fullDoc" regardless of the `Accept` header. I'm happy to ignore packuments for now then.
