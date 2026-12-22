From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.repl-session: 0.2.0 -> 0.3.1
Date: Tue, 22 Dec 2026 00:07:51 +0000
Message-ID: <605776.patch.766f63cc888c@nixpkgs.nixlore.dev>
In-Reply-To: <605776@nixpkgs.nixlore.dev>
References: <605776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605776/commits/766f63cc888c15445a4b5e503cf167db3b951934
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/entangled/repl-session/releases/tag/v0.3.1
Assisted-by: Antigravity (Gemini Neon)
---
 .../python-modules/repl-session/default.nix   | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/repl-session/default.nix b/pkgs/development/python-modules/repl-session/default.nix
index 1d570ec3c5fd..25f3e1bb2b2b 100644
--- a/pkgs/development/python-modules/repl-session/default.nix
+++ b/pkgs/development/python-modules/repl-session/default.nix
@@ -3,42 +3,56 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  argh,
+  click,
   msgspec,
   pexpect,
+  pyyaml,
+  jupyter-client,
+  pytestCheckHook,
+  ipykernel,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "repl-session";
-  version = "0.2.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "entangled";
     repo = "repl-session";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U3BiPyspDG0cSo6/3PvZ7++FNObWYVj/BHoT+f7CNXg=";
+    hash = "sha256-8Uz2hj/WcMQYKGYk/UobiMVwG4TPPWlp9PsavTRA5Bs=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    argh
+    click
     msgspec
     pexpect
+    pyyaml
   ];
 
+  optional-dependencies = {
+    jupyter = [ jupyter-client ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    ipykernel
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.jupyter;
+
   pythonImportsCheck = [
     "repl_session"
   ];
 
-  # upstream has no tests
-  doCheck = false;
-
   meta = {
     description = "Runs a session with a Read-Eval-Print-Loop (REPL)";
     homepage = "https://github.com/entangled/repl-session";
+    changelog = "https://github.com/entangled/repl-session/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ mjm ];
+    mainProgram = "repl-session";
   };
 })
