From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arviz: 1.3.0 -> 1.4.0
Date: Tue, 22 Dec 2026 10:00:47 +0000
Message-ID: <605936.patch.4c9fac214e9d@nixpkgs.nixlore.dev>
In-Reply-To: <605936@nixpkgs.nixlore.dev>
References: <605936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605936/commits/4c9fac214e9dea7b0d9af7d68647781c0e1c82a9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arviz-devs/arviz/compare/v1.3.0...v1.4.0

Changelog: https://github.com/arviz-devs/arviz/blob/v1.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/arviz-base/default.nix  | 2 +-
 pkgs/development/python-modules/arviz-plots/default.nix | 7 +------
 pkgs/development/python-modules/arviz-stats/default.nix | 2 +-
 pkgs/development/python-modules/arviz/default.nix       | 6 +++---
 4 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/arviz-base/default.nix b/pkgs/development/python-modules/arviz-base/default.nix
index 2451862a6c39..00415d612b9f 100644
--- a/pkgs/development/python-modules/arviz-base/default.nix
+++ b/pkgs/development/python-modules/arviz-base/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     owner = "arviz-devs";
     repo = "arviz-base";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-viGjQrAeelzC7DBqMA4kltBllDAXJvymWdntOMYapEA=";
+    hash = "sha256-4uw4l80GjqYYx+UYevGBridFCj45wsQ+r8UDs6KcHsY=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/arviz-plots/default.nix b/pkgs/development/python-modules/arviz-plots/default.nix
index 40ce8bf8214c..34961ca910e2 100644
--- a/pkgs/development/python-modules/arviz-plots/default.nix
+++ b/pkgs/development/python-modules/arviz-plots/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage (finalAttrs: {
     owner = "arviz-devs";
     repo = "arviz-plots";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FHhF/spTt1KPVG45Dtdkf/C41VbOU+CXUSoeCfOWR50=";
+    hash = "sha256-bAeh009/eUKalzT2W6VFQ0EnbbmtuFz4b5Gcxtx1RHQ=";
   };
 
   build-system = [
@@ -112,11 +112,6 @@ buildPythonPackage (finalAttrs: {
     webcolors
   ];
 
-  disabledTests = [
-    # flaky, timeout
-    "test_plot_trace_dist"
-  ];
-
   meta = {
     description = "ArviZ modular plotting";
     homepage = "https://github.com/arviz-devs/arviz-plots";
diff --git a/pkgs/development/python-modules/arviz-stats/default.nix b/pkgs/development/python-modules/arviz-stats/default.nix
index 5b5e1fb36882..45786c6a3182 100644
--- a/pkgs/development/python-modules/arviz-stats/default.nix
+++ b/pkgs/development/python-modules/arviz-stats/default.nix
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
     owner = "arviz-devs";
     repo = "arviz-stats";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kg112pr5Jx3SDYOsrPL6AhRuzSPiUnRw4xpuANfF02Y=";
+    hash = "sha256-gZjfLmk2jf8XgpggsdjZMjx1xaeNH0EGd/NFqT/+KX8=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index 261592a6644d..ab62695e2230 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arviz";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arviz-devs";
     repo = "arviz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YQ+0dUXl432cTtBJCNzekHtTiA+c25Q/1P2iqHj+TXk=";
+    hash = "sha256-RudVwM+DagiBOjbR+g8HtL8z+MBdJZuQ9gKPF2PjueU=";
   };
 
   build-system = [
@@ -47,7 +47,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Library for exploratory analysis of Bayesian models";
     homepage = "https://arviz-devs.github.io/arviz/";
-    changelog = "https://github.com/arviz-devs/arviz/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/arviz-devs/arviz/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ omnipotententity ];
   };
