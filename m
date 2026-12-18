From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mdformat-gfm-alerts: 2.0.0 -> 2.1.0
Date: Fri, 18 Dec 2026 20:31:39 +0000
Message-ID: <604387.patch.55da65df2045@nixpkgs.nixlore.dev>
In-Reply-To: <604387@nixpkgs.nixlore.dev>
References: <604387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604387/commits/55da65df2045595ffec8e6448047d80427f0c181
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mdformat-gfm-alerts/default.nix              | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix b/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix
index 9b46ebf11a6f..818f28e85d1d 100644
--- a/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix
+++ b/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix
@@ -2,32 +2,38 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+  uv-build,
   mdformat,
   mdit-py-plugins,
   pytestCheckHook,
+  pytest-timeout,
+  hypothesis,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "mdformat-gfm-alerts";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KyleKing";
     repo = "mdformat-gfm-alerts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hfi4Ek91G8WHAWjv7m52ZnT5Je9QyZT4yWSecaeTcvA=";
+    hash = "sha256-o8cl0yBugYSRClP36OvZEsLSOb0n8fHriNbqJmBVzDo=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ uv-build ];
 
   dependencies = [
     mdformat
     mdit-py-plugins
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-timeout
+    hypothesis
+  ];
 
   pythonImportsCheck = [ "mdformat_gfm_alerts" ];
 
