From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Thu, 24 Dec 2026 01:32:22 +0000
Message-ID: <531657.c8016176747@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#issuecomment-8016176747
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reverting immich to 3.4.3 and applying the following diff, I can't reproduce the error you mentioned :o

```patch
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index ea63e9393add..7ffc575189ed 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -2,8 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchPnpmDeps,
-  pnpmConfigHook,
+  fetchPnpmCache,
+  pnpmCacheConfigHook,
   pnpm_11,
   python3,
   nodejs,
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
