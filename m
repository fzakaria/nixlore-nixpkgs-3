From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datalad: 1.8.1 -> 1.9.0
Date: Wed, 30 Dec 2026 00:56:29 +0000
Message-ID: <609227.patch.c1c38788248c@nixpkgs.nixlore.dev>
In-Reply-To: <609227@nixpkgs.nixlore.dev>
References: <609227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609227/commits/c1c38788248cea3f14622c6aa947d68904881f96
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/datalad/datalad/compare/1.8.1...1.9.0

Changelog: https://github.com/datalad/datalad/blob/1.9.0/CHANGELOG.md
---
 .../python-modules/datalad/default.nix        | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index 35714310962c..4c4b04d3e93a 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -5,6 +5,7 @@
   stdenv,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
   git,
   versioneer,
   # core
@@ -38,6 +39,7 @@
   # win
   colorama,
   # tests
+  bashInteractive,
   pytest-retry,
   pytest-xdist,
   pytestCheckHook,
@@ -48,22 +50,22 @@
 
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
-
   postPatch = ''
     # Remove vendorized versioneer.py
     rm versioneer.py
@@ -82,7 +84,9 @@ buildPythonPackage (finalAttrs: {
   dependencies =
     finalAttrs.passthru.optional-dependencies.core
     ++ finalAttrs.passthru.optional-dependencies.downloaders
-    ++ finalAttrs.passthru.optional-dependencies.publish;
+    ++ finalAttrs.passthru.optional-dependencies.publish
+    # Required by the shell completions installed below
+    ++ [ argcomplete ];
 
   optional-dependencies = {
     # order matches upstream pyproject.toml
@@ -125,14 +129,20 @@ buildPythonPackage (finalAttrs: {
       --bash <($out/bin/datalad shell-completion) \
       --zsh  <($out/bin/datalad shell-completion)
     wrapProgram $out/bin/datalad \
-      --prefix PATH : "${git-annex}/bin" \
+      --prefix PATH : "${git}/bin:${git-annex}/bin" \
       --prefix PYTHONPATH : "$PYTHONPATH"
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   preCheck = ''
     export HOME=$TMPDIR
     export DATALAD_TESTS_NONETWORK=1
-    export PATH="$PATH:$out/bin"
+    # argcomplete invokes compgen, which is unavailable in non-interactive Bash
+    export PATH="${bashInteractive}/bin:$PATH:$out/bin"
   '';
 
   disabledTestMarks = [
@@ -169,6 +179,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    bashInteractive
     p7zip
     pytest-retry
     pytest-xdist
@@ -193,6 +204,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://www.datalad.org";
     changelog = "https://github.com/datalad/datalad/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
+    mainProgram = "datalad";
     maintainers = with lib.maintainers; [
       renesat
       malik
