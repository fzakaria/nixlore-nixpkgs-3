From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gherkin-official: 43.1.1 -> 43.1.2
Date: Fri, 25 Dec 2026 20:38:59 +0000
Message-ID: <607372.patch.d566770a30cf@nixpkgs.nixlore.dev>
In-Reply-To: <607372@nixpkgs.nixlore.dev>
References: <607372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607372/commits/d566770a30cfe9993cc8db2447dc6713e02d3375
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cucumber/gherkin/compare/v43.1.1...v43.1.2

Changelog: https://github.com/cucumber/gherkin/blob/v43.1.2/CHANGELOG.md
---
 .../development/python-modules/gherkin-official/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gherkin-official/default.nix b/pkgs/development/python-modules/gherkin-official/default.nix
index 7366008faee7..e5fd28812d73 100644
--- a/pkgs/development/python-modules/gherkin-official/default.nix
+++ b/pkgs/development/python-modules/gherkin-official/default.nix
@@ -9,21 +9,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gherkin-official";
-  version = "43.1.1";
+  version = "43.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cucumber";
     repo = "gherkin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CIp8h1UAfZ1Tz7vY58zx/D0/fawjDI42yiNqsJE7aW4=";
+    hash = "sha256-VyPC4a0GuIX6UTpeXoNscz0qPqQUBX3aJ8fMiKm5WHw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.13.0,<0.14.0' uv_build
+      --replace-fail 'uv_build>=0.14.0,<0.15.0' uv_build
   '';
 
   build-system = [ uv-build ];
