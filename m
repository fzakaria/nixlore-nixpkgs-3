From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kestra: use GitHub tag for src
Date: Sun, 27 Dec 2026 22:22:14 +0000
Message-ID: <608244.patch.c997d053870f@nixpkgs.nixlore.dev>
In-Reply-To: <608244@nixpkgs.nixlore.dev>
References: <608244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608244/commits/c997d053870fc8d32f25832d2e092f7848d523a1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kestra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/kestra/default.nix b/pkgs/development/python-modules/kestra/default.nix
index 4fb2fd5a8aef..e039d53a6765 100644
--- a/pkgs/development/python-modules/kestra/default.nix
+++ b/pkgs/development/python-modules/kestra/default.nix
@@ -25,9 +25,8 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "kestra-io";
     repo = "libs";
-    # No tags for 2.0.0. This is the commit corresponding to 2.0.0 on PyPI
-    rev = "b21cb7bde0ab77755d617cccc46dab4db631fdcf";
-    hash = "sha256-TdlztAih/SZdl3UWa/+SLwFGJ9lbQYcHC7moiUIcaOU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eb17VxGsGCgoZgFflUYt0MSxbZQDB4WDfpj5RyfvFb0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
@@ -54,6 +53,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Infinitely scalable orchestration and scheduling platform, creating, running, scheduling, and monitoring millions of complex pipelines";
     homepage = "https://github.com/kestra-io/libs";
+    changelog = "https://github.com/kestra-io/kestra/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ DataHearth ];
   };
