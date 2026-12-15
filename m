From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jrnl: 4.2 -> 4.6
Date: Tue, 15 Dec 2026 21:57:51 +0000
Message-ID: <602972.patch.0d6c087b1c9e@nixpkgs.nixlore.dev>
In-Reply-To: <602972@nixpkgs.nixlore.dev>
References: <602972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602972/commits/0d6c087b1c9ec21e1ddc328b6fc04a794bed55dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jrnl-org/jrnl/compare/v4.2...v4.6

Changelog: https://github.com/jrnl-org/jrnl/releases/tag/v4.6
---
 pkgs/by-name/jr/jrnl/package.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/jr/jrnl/package.nix b/pkgs/by-name/jr/jrnl/package.nix
index 03cbb92be203..b2cfefdc7203 100644
--- a/pkgs/by-name/jr/jrnl/package.nix
+++ b/pkgs/by-name/jr/jrnl/package.nix
@@ -9,26 +9,16 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "jrnl";
-  version = "4.2";
+  version = "4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jrnl-org";
     repo = "jrnl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x0JoYJzD6RnuHbRsQMgrhHsNW6nVEVeoDjtPop2eg+w=";
+    hash = "sha256-g75/XY5ET09z87yogI2Jd3kRvexxBxulQdus+OjT0ck=";
   };
 
-  postPatch = ''
-    # Support pytest_bdd 7.1.2 and later, https://github.com/jrnl-org/jrnl/pull/1878
-    substituteInPlace tests/lib/when_steps.py \
-      --replace-fail "from pytest_bdd.steps import inject_fixture" "from pytest_bdd.compat import inject_fixture"
-  '';
-
-  disabledTests = [
-    "test_override_configured_linewrap_with_a_value_of_23"
-  ];
-
   build-system = with python3.pkgs; [ poetry-core ];
 
   dependencies = with python3.pkgs; [
@@ -51,7 +41,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   nativeCheckInputs = with python3.pkgs; [
     pytest-bdd
     pytest-xdist
-    (pytestCheckHook.override { pytest = pytest_7; })
+    pytestCheckHook
     toml
     writableTmpDirAsHomeHook
   ];
