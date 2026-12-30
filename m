From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alps: 1.4.2 -> 1.5.5
Date: Wed, 30 Dec 2026 11:32:07 +0000
Message-ID: <607911.c8219478154@nixpkgs.nixlore.dev>
In-Reply-To: <607911@nixpkgs.nixlore.dev>
References: <607911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607911#issuecomment-8219478154
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#607911](https://github.com/NixOS/nixpkgs/pull/607911)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52739072147/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · a7e960d44114841b6ce67269611b0eeb7f0b5470 → a7e960d44114841b6ce67269611b0eeb7f0b5470\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base a7e960d44114841b6ce67269611b0eeb7f0b5470 --head a7e960d44114841b6ce67269611b0eeb7f0b5470 --patch /dev/stdin <<'PATCH'
diff --git a/nixos/tests/alps.nix b/nixos/tests/alps.nix
index b33428378bc2fa8a6b87cad0f27a62d2408e69dc..a1c0a25eaa1236f62c95c7264e592c0633660ff6 100644
--- a/nixos/tests/alps.nix
+++ b/nixos/tests/alps.nix
@@ -103,7 +103,7 @@ in
             req = Request(
                 urljoin(baseurl, "session"),
                 data=data,
-                headers={"Content-Type": "application/json"},
+                headers={"Content-Type": "application/json", "Origin": baseurl},
                 method="POST",
             )
             with opener.open(req) as ret:
@@ -120,7 +120,11 @@ in
                 print(ret.url)
                 assert ret.url != urljoin(baseurl, "#/login")
 
-            req = Request(urljoin(baseurl, "session"), method="DELETE")
+            req = Request(
+                urljoin(baseurl, "session"),
+                headers={"Origin": baseurl, "X-Requested-With": "XMLHttpRequest"},
+                method="DELETE",
+            )
             with opener.open(req) as ret:
                 # Check that the alps_session cookie is now gone
                 print(cookiejar)
diff --git a/pkgs/by-name/al/alps/package.nix b/pkgs/by-name/al/alps/package.nix
index 8a7fc94b0a808d2dc1684494a94d6c3250974fdd..d75d0404a4730af4ebab98efddb138c3c5242a82 100644
--- a/pkgs/by-name/al/alps/package.nix
+++ b/pkgs/by-name/al/alps/package.nix
@@ -1,22 +1,25 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   buildNpmPackage,
   fetchFromGitHub,
   nixosTests,
   util-linux,
   versionCheckHook,
+  nix-update-script,
 }:
 buildGoModule (finalAttrs: {
   pname = "alps";
-  version = "1.4.2";
+  version = "1.5.5";
   __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "migadu";
     repo = "alps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LQlujdU6mJA7y5wqYKX2s8KTul/PPagCWmLtuT81HbM=";
+    hash = "sha256-5GsSy89+dpFdqhPPC739llVZoypliPCsYOkXk58wRrk=";
   };
 
   postPatch = ''
@@ -28,7 +31,7 @@ buildGoModule (finalAttrs: {
     cp -r ${finalAttrs.passthru.frontend} frontend/dist
   '';
 
-  vendorHash = "sha256-vsqTMmk9ErLHa0JoiowOtKDjoGMHV3OJnVEE5FQzaAI=";
+  vendorHash = "sha256-5YXbKhJ4JZXAdh4/RgRG+XO+iHHXQB2FWMYKZRiBlp4=";
 
   subPackages = [ "cmd/alps" ];
 
@@ -37,6 +40,22 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
+  checkFlags =
+    let
+      skippedDarwinTests = [
+        # pledgePaths stats /etc, which fails with EPERM in the Darwin sandbox
+        "TestPledgeKeepsTheLogVisibleFromTheFirstUnveil"
+        "TestPledgeLogPathUsesRealNames"
+        "TestPledgeNeedsATempDirectoryBelowRoot"
+        "TestPledgeZoneSourcesAreReadOnly"
+        "TestPledgeOnlyReadsAssetsOfLoadedPlugins"
+        "TestPledgeChecksLinksEvenWhenAssetsAreMissing"
+      ];
+    in
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      "-skip=^${lib.concatStringsSep "$|^" skippedDarwinTests}$"
+    ];
+
   postInstall = ''
     install -Dm644 -t "$out/lib/systemd/system/" dist/alps.service
   '';
@@ -51,7 +70,7 @@ buildGoModule (finalAttrs: {
       inherit (finalAttrs) version src;
       sourceRoot = "${finalAttrs'.src.name}/frontend";
 
-      npmDepsHash = "sha256-UybfjBDE0+QKwvLOclGuasSKN9ZOcpmMaCCoGfVw1dw=";
+      npmDepsHash = "sha256-7SoaHOqs1dh6Dd4OEH2XA2qPytfY8czFJX152EljW0I=";
 
       postPatch = ''
         rm -r dist
@@ -67,6 +86,7 @@ buildGoModule (finalAttrs: {
       '';
     });
     tests = { inherit (nixosTests) alps; };
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=frontend" ]; };
   };
 
   meta = {
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 2 packages
- `alps.tests.alps`
- `alps`

---

---
### `x86_64-linux`

✅ → ✅ · 2 packages
- `alps.tests.alps`
- `alps`
