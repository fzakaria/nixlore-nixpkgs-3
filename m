From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.datalad: 1.8.1 -> 1.9.0
Date: Wed, 30 Dec 2026 11:20:49 +0000
Message-ID: <609227.c8219204024@nixpkgs.nixlore.dev>
In-Reply-To: <609227@nixpkgs.nixlore.dev>
References: <609227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609227#issuecomment-8219204024
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230112049.AcQtPc6WK1XdNLSyqNqzUq4QKxDzs80ZdLqVxZ8qLcE@z>

## :white_check_mark: `npb` result for [#609227](https://github.com/NixOS/nixpkgs/pull/609227)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52735456546/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 1e16b38ffae2765ce0924ca5849458d92ce09091 → 1e16b38ffae2765ce0924ca5849458d92ce09091\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 1e16b38ffae2765ce0924ca5849458d92ce09091 --head 1e16b38ffae2765ce0924ca5849458d92ce09091 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/development/python-modules/datalad-core/default.nix b/pkgs/development/python-modules/datalad-core/default.nix
index 462f0638334f433695475c288af4143f0f27b3c7..82bf236786338120e69566923d1a9b1343183ded 100644
--- a/pkgs/development/python-modules/datalad-core/default.nix
+++ b/pkgs/development/python-modules/datalad-core/default.nix
@@ -1,15 +1,25 @@
 {
+  lib,
   buildPythonPackage,
-  datalad,
-  datasalad,
   fetchgit,
-  git,
-  git-annex,
+
+  # nativeBuildInputs
+  gitMinimal,
+
+  # build-system
   hatch-vcs,
   hatchling,
-  lib,
+
+  # dependencies
+  datalad,
+  datasalad,
   looseversion,
   more-itertools,
+
+  # optional-dependencies
+  git-annex,
+
+  # tests
   pytestCheckHook,
 }:
 
@@ -28,12 +38,12 @@ buildPythonPackage (finalAttrs: {
   env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.3.0";
 
   nativeBuildInputs = [
-    git
+    gitMinimal
   ];
 
   build-system = [
-    hatchling
     hatch-vcs
+    hatchling
   ];
 
   dependencies = [
@@ -61,6 +71,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "datalad_core" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Core library for the datalad-framework";
     homepage = "https://www.datalad.org";
diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
index aa66b2447cd7db36b18687bcef57a76697eeda5e..ee78363f2bc3857e0b84ca62682b4f14215b9538 100644
--- a/pkgs/development/python-modules/datalad-next/default.nix
+++ b/pkgs/development/python-modules/datalad-next/default.nix
@@ -1,26 +1,36 @@
 {
   lib,
-  annexremote,
   buildPythonPackage,
-  datalad-core,
-  datasalad,
-  distutils,
   fetchFromGitHub,
-  git-annex,
-  git,
+
+  # nativeBuildInputs
+  gitMinimal,
+
+  # build-system
   hatch-vcs,
   hatchling,
+
+  # dependencies
+  annexremote,
+  datalad-core,
+  datasalad,
   humanize,
   more-itertools,
+
+  # optional-dependencies
+  # httpsupport:
+  requests,
+  requests-toolbelt,
+
+  # tests
+  git-annex,
   openssh,
   psutil,
   pytestCheckHook,
-  pythonAtLeast,
-  requests-toolbelt,
-  requests,
   unzip,
   webdavclient3,
   writableTmpDirAsHomeHook,
+  pythonAtLeast,
 }:
 
 buildPythonPackage {
@@ -35,26 +45,29 @@ buildPythonPackage {
     hash = "sha256-uuLempOqrEVuDkb8Bzut+kjH27NdRK0vpXDoPZmcNsY=";
   };
 
-  env.SETUPTOOLS_SCM_PRETEND_VERSION = "1.6.0";
-
   # add "flaky" as marker, since `strict-markers` is enabled
   postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail \
+    substituteInPlace pyproject.toml \
+      --replace-fail \
         '"without_http_proxy",' \
         '"without_http_proxy",  "flaky",'
   '';
 
-  nativeBuildInputs = [ git ];
+  nativeBuildInputs = [
+    gitMinimal
+  ];
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = "1.6.0";
 
   build-system = [
-    hatchling
     hatch-vcs
+    hatchling
   ];
 
   dependencies = [
     annexremote
-    datasalad
     datalad-core
+    datasalad
     humanize
     more-itertools
   ];
@@ -135,6 +148,9 @@ buildPythonPackage {
     "test_tree_with_broken_symlinks"
   ];
 
+  # Tests use ports on localhost
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "datalad_next" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/datalad/complete-directories.patch b/pkgs/development/python-modules/datalad/complete-directories.patch
new file mode 100644
index 0000000000000000000000000000000000000000..0c1e7bb8301b9b20f40e7b3af2a95f829c9bcbfe
--- /dev/null
+++ b/pkgs/development/python-modules/datalad/complete-directories.patch
@@ -0,0 +1,18 @@
+--- a/datalad/cli/completers.py
++++ b/datalad/cli/completers.py
+@@ -152,7 +152,14 @@
+     try:
+         with os.scandir(os.path.join(
+                 _get_pwd(parsed_args), os.path.expanduser(dirname))) as it:
+-            names = [e.name for e in it if e.is_dir()]
++            names = []
++            for entry in it:
++                try:
++                    if entry.is_dir():
++                        names.append(entry.name)
++                except OSError:
++                    # Skip entries whose metadata cannot be read
++                    continue
+     except OSError as e:
+         lgr.debug("No directories to complete: %s", CapturedException(e))
+         return []
diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index 35714310962c28ddf66131d51172b67a1c62d7e7..c67db548667392604ed0a59e4650fd19cfa776d0 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -1,15 +1,25 @@
 {
-  buildPythonPackage,
   lib,
-  setuptools,
   stdenv,
+  buildPythonPackage,
   fetchFromGitHub,
+
+  # nativeBuildInputs
+  gitMinimal,
   installShellFiles,
-  git,
+
+  # build-system
+  setuptools,
   versioneer,
-  # core
+
+  # dependencies
+  argcomplete,
+
+  # optional-dependencies
+  # core:
   platformdirs,
   chardet,
+  distro,
   iso8601,
   humanize,
   fasteners,
@@ -18,60 +28,69 @@
   tqdm,
   annexremote,
   looseversion,
-  git-annex,
   giturlparse,
-  # downloaders
+  colorama,
+  # downloaders:
   boto3,
   keyrings-alt,
   keyring,
   msgpack,
   requests,
-  # publish
+  # publish:
   python-gitlab,
-  # misc
-  argcomplete,
+  # misc:
   pyperclip,
   python-dateutil,
-  # duecredit
+  # duecredit:
   duecredit,
-  distro,
-  # win
-  colorama,
+
+  # postInstall
+  git-annex,
+
   # tests
+  addBinToPathHook,
+  bashInteractive,
+  curl,
+  httpretty,
+  p7zip,
   pytest-retry,
   pytest-xdist,
   pytestCheckHook,
-  p7zip,
-  curl,
-  httpretty,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "datalad";
-  version = "1.8.1";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "datalad";
     repo = "datalad";
     tag = finalAttrs.version;
-    hash = "sha256-+iw9zRL8eyOGwlyHed8hyDkSJ91/DQZ2zwQ8Yj80sWM=";
+    # Hash variance between Darwin and Linux
+    postFetch = ''
+      cd "$out"
+      rm -rf docs
+      rm CLAUDE.md
+    '';
+    hash = "sha256-ry8Q5RjzG3QlwJ03btu4JWC5Kvm0kCyxTH+8eyN5Lh8=";
   };
 
-  # Hash variance between Darwin and Linux
-  postFetch = ''
-    rm -rf docs
-    rm CLAUDE.md
-  '';
+  patches = [
+    # Do not let one unreadable entry hide all other completion candidates
+    ./complete-directories.patch
+  ];
 
+  # Remove vendorized versioneer.py
   postPatch = ''
-    # Remove vendorized versioneer.py
     rm versioneer.py
   '';
 
   nativeBuildInputs = [
+    gitMinimal
     installShellFiles
-    git
   ];
 
   build-system = [
@@ -82,7 +101,11 @@ buildPythonPackage (finalAttrs: {
   dependencies =
     finalAttrs.passthru.optional-dependencies.core
     ++ finalAttrs.passthru.optional-dependencies.downloaders
-    ++ finalAttrs.passthru.optional-dependencies.publish;
+    ++ finalAttrs.passthru.optional-dependencies.publish
+    ++ [
+      # Required by the shell completions installed below
+      argcomplete
+    ];
 
   optional-dependencies = {
     # order matches upstream pyproject.toml
@@ -125,14 +148,16 @@ buildPythonPackage (finalAttrs: {
       --bash <($out/bin/datalad shell-completion) \
       --zsh  <($out/bin/datalad shell-completion)
     wrapProgram $out/bin/datalad \
-      --prefix PATH : "${git-annex}/bin" \
+      --prefix PATH : "${gitMinimal}/bin:${git-annex}/bin" \
       --prefix PYTHONPATH : "$PYTHONPATH"
   '';
 
   preCheck = ''
-    export HOME=$TMPDIR
     export DATALAD_TESTS_NONETWORK=1
-    export PATH="$PATH:$out/bin"
+  ''
+  # argcomplete invokes compgen, which is unavailable in non-interactive Bash
+  + ''
+    export PATH="${bashInteractive}/bin:$PATH"
   '';
 
   disabledTestMarks = [
@@ -169,13 +194,17 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    addBinToPathHook
+    bashInteractive
+    curl
+    git-annex
+    httpretty
     p7zip
     pytest-retry
     pytest-xdist
     pytestCheckHook
-    git-annex
-    curl
-    httpretty
+    versionCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   pytestFlags = [
@@ -193,6 +222,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://www.datalad.org";
     changelog = "https://github.com/datalad/datalad/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
+    mainProgram = "datalad";
     maintainers = with lib.maintainers; [
       renesat
       malik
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

🚫 → ✅ · 7 packages (5 unique)
- `datalad-gooey` = `python314Packages.datalad-gooey`
- `datalad` = `python314Packages.datalad`
- `python314Packages.datalad-core`
- `python314Packages.datalad-next`
- `python314Packages.heudiconv`

---

---
### `x86_64-linux`

🚫 → ✅ · 7 packages (5 unique)
- `datalad-gooey` = `python314Packages.datalad-gooey`
- `datalad` = `python314Packages.datalad`
- `python314Packages.datalad-core`
- `python314Packages.datalad-next`
- `python314Packages.heudiconv`
