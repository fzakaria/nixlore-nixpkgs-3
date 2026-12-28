From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alps: 1.4.2 -> 1.5.5
Date: Mon, 28 Dec 2026 00:58:53 +0000
Message-ID: <607911.c8134951433@nixpkgs.nixlore.dev>
In-Reply-To: <607911@nixpkgs.nixlore.dev>
References: <607911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607911#issuecomment-8134951433
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#607911](https://github.com/NixOS/nixpkgs/pull/607911)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52196647812/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 249a1e21bb8651b95d6ce86b56961b1294ec6dc1 → 249a1e21bb8651b95d6ce86b56961b1294ec6dc1\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 249a1e21bb8651b95d6ce86b56961b1294ec6dc1 --head 249a1e21bb8651b95d6ce86b56961b1294ec6dc1 --patch /dev/stdin <<'PATCH'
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
index 8a7fc94b0a808d2dc1684494a94d6c3250974fdd..86d8ee3ce5091ce62bec8d41f305f919207da437 100644
--- a/pkgs/by-name/al/alps/package.nix
+++ b/pkgs/by-name/al/alps/package.nix
@@ -6,17 +6,18 @@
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
 
   src = fetchFromGitHub {
     owner = "migadu";
     repo = "alps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LQlujdU6mJA7y5wqYKX2s8KTul/PPagCWmLtuT81HbM=";
+    hash = "sha256-5GsSy89+dpFdqhPPC739llVZoypliPCsYOkXk58wRrk=";
   };
 
   postPatch = ''
@@ -28,7 +29,7 @@ buildGoModule (finalAttrs: {
     cp -r ${finalAttrs.passthru.frontend} frontend/dist
   '';
 
-  vendorHash = "sha256-vsqTMmk9ErLHa0JoiowOtKDjoGMHV3OJnVEE5FQzaAI=";
+  vendorHash = "sha256-5YXbKhJ4JZXAdh4/RgRG+XO+iHHXQB2FWMYKZRiBlp4=";
 
   subPackages = [ "cmd/alps" ];
 
@@ -51,7 +52,7 @@ buildGoModule (finalAttrs: {
       inherit (finalAttrs) version src;
       sourceRoot = "${finalAttrs'.src.name}/frontend";
 
-      npmDepsHash = "sha256-UybfjBDE0+QKwvLOclGuasSKN9ZOcpmMaCCoGfVw1dw=";
+      npmDepsHash = "sha256-7SoaHOqs1dh6Dd4OEH2XA2qPytfY8czFJX152EljW0I=";
 
       postPatch = ''
         rm -r dist
@@ -67,6 +68,7 @@ buildGoModule (finalAttrs: {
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
