From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cement: fix build
Date: Thu, 31 Dec 2026 15:29:07 +0000
Message-ID: <609852.c8258148912@nixpkgs.nixlore.dev>
In-Reply-To: <609852@nixpkgs.nixlore.dev>
References: <609852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609852#issuecomment-8258148912
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#609852](https://github.com/NixOS/nixpkgs/pull/609852)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52989025945/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 248672cd77679becf16e59ab71afca9a3094fd87 → 248672cd77679becf16e59ab71afca9a3094fd87\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 248672cd77679becf16e59ab71afca9a3094fd87 --head 248672cd77679becf16e59ab71afca9a3094fd87 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/aw/awsebcli/package.nix b/pkgs/by-name/aw/awsebcli/package.nix
index 7557834b8fa7067cc100c25c7c74aa5a1ed7d028..b807ed5f11a7877fe70f5cca69d1c6eb7f1f98de 100644
--- a/pkgs/by-name/aw/awsebcli/package.nix
+++ b/pkgs/by-name/aw/awsebcli/package.nix
@@ -18,8 +18,10 @@ let
           hash = "sha256-NC4n21SmYW3RiS7QuzWXoifO4z3C2FVgQm3xf8qQcFg=";
         };
         patches = [ ];
+        postPatch = "";
         build-system = old.build-system or [ ] ++ (with python.pkgs; [ setuptools ]);
         doCheck = false;
+        meta.changelog = "";
       });
     };
   };
@@ -45,6 +47,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     "pathspec"
     "packaging"
     "PyYAML"
+    "python-dateutil"
     "six"
     "termcolor"
     "urllib3"
@@ -63,6 +66,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     requests
     semantic-version
     setuptools
+    six
     tabulate
     termcolor
     wcwidth
diff --git a/pkgs/development/python-modules/cement/default.nix b/pkgs/development/python-modules/cement/default.nix
index 0899fbae7cdb2ae2f0ce6395b555f7c5e405be47..22db4b27b85829df20fe4a713ff4e4eb62461e3c 100644
--- a/pkgs/development/python-modules/cement/default.nix
+++ b/pkgs/development/python-modules/cement/default.nix
@@ -18,7 +18,7 @@
   watchdog,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cement";
   version = "3.0.16";
   pyproject = true;
@@ -26,10 +26,17 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "datafolklabs";
     repo = "cement";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-oSVZrplmcZbN5engQ54f5siLNWoR13qcKuhxNA62jDU=";
   };
 
+  # README is invalid in project.dynamic (must be lowercase) and readme is
+  # already declared statically and pdm-backend 2.5.0+ rejects it during validation.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'dynamic = ["version", "README"]' 'dynamic = ["version"]'
+  '';
+
   build-system = [ pdm-backend ];
 
   optional-dependencies = {
@@ -54,7 +61,7 @@ buildPythonPackage rec {
     pytestCheckHook
     requests
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "cement" ];
 
@@ -78,9 +85,9 @@ buildPythonPackage rec {
   meta = {
     description = "CLI Application Framework for Python";
     homepage = "https://builtoncement.com/";
-    changelog = "https://github.com/datafolklabs/cement/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/datafolklabs/cement/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ eqyiel ];
     mainProgram = "cement";
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c1e7a2952958d2a34de736acb4703fab4a86920..6050c6a025d93aa8cd9d9cf0d96da175c2df5b41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1360,6 +1360,8 @@ with pkgs;
       '';
     });
 
+  cement = with python3Packages; toPythonApplication cement;
+
   cleanit = with python3Packages; toPythonApplication cleanit;
 
   clickgen = with python3Packages; toPythonApplication clickgen;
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

➖ → ✅ · 1 package
- `cement`

🚫 → ✅ · 1 package
- `sylkserver`

❌ → ✅ · 3 packages
- `awsebcli`
- `python314Packages.cement`
- `python315Packages.cement`

---

---
### `x86_64-linux`

➖ → ✅ · 1 package
- `cement`

🚫 → ✅ · 1 package
- `sylkserver`

❌ → ✅ · 3 packages
- `awsebcli`
- `python314Packages.cement`
- `python315Packages.cement`
