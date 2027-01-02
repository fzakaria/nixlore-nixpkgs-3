From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] librelane: 3.0.17 -> 3.1.1
Date: Sat, 02 Jan 2027 14:10:34 +0000
Message-ID: <610635.patch.7687eea7731d@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/7687eea7731dcc145ca480a08448690a1d244777
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.6, claude-sonnet-5-6)
Co-Authored-By: Claude Sonnet 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/li/librelane/package.nix | 41 +++++----------------------
 1 file changed, 7 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
index b34371d52744..b7584b54b972 100644
--- a/pkgs/by-name/li/librelane/package.nix
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -2,7 +2,6 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  fetchpatch,
   nix-update-script,
 
   # nativeBuildInputs
@@ -24,35 +23,16 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "librelane";
-  version = "3.0.17";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "librelane";
     repo = "librelane";
     tag = finalAttrs.version;
-    hash = "sha256-/vJzgyBtaBqN2pfTz7gt+a6eXma09one5wZdN30sa3I=";
+    hash = "sha256-2PEFyfqBLEfMWR4Q6tTUUnrqAMmUTbzgAI9WxZyIF84=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "openroad-26Q4.patch";
-      url = "https://github.com/librelane/librelane/commit/750a6cf15bfc.patch";
-      excludes = [
-        ".github/*"
-        ".gitignore"
-        "Changelog.md"
-        "flake.nix"
-        "nix/*"
-        "pyproject.toml"
-        "test/*"
-        # only cosmetic changes, and does not apply
-        "librelane/scripts/odbpy/power_utils.py"
-      ];
-      hash = "sha256-8yb6d9z+zULEAGKG336vfaecQilFrBddSnp6ttHDjk8=";
-    })
-  ];
-
   build-system = [
     python3Packages.poetry-core
   ];
@@ -62,19 +42,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
-    "click"
-    "rapidfuzz"
     # librelane pins cloup<4; every name it imports from cloup still exists in
     # cloup 4.0.0.
     "cloup"
-    # librelane pins ciel<3; only Family.by_name/get_ciel_home/fetch()
-    # (unchanged in ciel 3.0.0) are used, so the pin is safe to relax.
-    "ciel"
-    # yamlcore 0.1 only makes libyaml optional; CCoreLoader is unchanged.
-    "yamlcore"
-    # lln-libparse versions follow yosys; the Python API is unchanged.
-    "lln-libparse"
-    # librelane pins deprecated<2; deprecated.sphinx.deprecated still takes the same arguments.
+    # rapidfuzz 4 keeps the fuzz and process calls librelane uses.
+    "rapidfuzz"
+    # librelane pins deprecated<2; deprecated.sphinx.deprecated is unchanged.
     "deprecated"
   ];
 
@@ -82,9 +55,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     click
     cloup
     deprecated
-    httpx
+    httpx2
     lln-libparse
     lxml
+    minitcl
     numpy
     pandas
     pdk-ciel
@@ -94,7 +68,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     rapidfuzz
     rich
     semver
-    tkinter
     yamlcore
   ];
 
