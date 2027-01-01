From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.lookyloo-models: 0.5.1 -> 0.5.6
Date: Fri, 01 Jan 2027 15:58:45 +0000
Message-ID: <610201.patch.023217c725b1@nixpkgs.nixlore.dev>
In-Reply-To: <610201@nixpkgs.nixlore.dev>
References: <610201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610201/commits/023217c725b13c3f64497bd90a183d21b1d41f57
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Lookyloo/lookyloo-models/releases/tag/vv0.5.6
---
 .../python-modules/lookyloo-models/default.nix     | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/lookyloo-models/default.nix b/pkgs/development/python-modules/lookyloo-models/default.nix
index d3d733065bdb..3300dc3d8d3a 100644
--- a/pkgs/development/python-modules/lookyloo-models/default.nix
+++ b/pkgs/development/python-modules/lookyloo-models/default.nix
@@ -1,25 +1,26 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  uv-build,
   dateparser,
+  fetchFromGitHub,
+  jiter,
   orjson,
-  pydantic,
   pydantic-extra-types,
+  pydantic,
   ua-parser,
+  uv-build,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "lookyloo-models";
-  version = "0.5.1";
+  version = "0.5.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lookyloo";
     repo = "lookyloo-models";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IIQSkLYTGxT5nIGHzN+O121UFmlQBIkEGnLnKWoAY/k=";
+    hash = "sha256-gTyRIfCHyGzGaZAHd04/KpB2SbbxA5fwO6TwKSoiA0Q=";
   };
 
   postPatch = ''
@@ -36,6 +37,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     dateparser
+    jiter
     orjson
     pydantic
     pydantic-extra-types
@@ -50,7 +52,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Set of models representing data passed around across the toolchain";
     homepage = "https://github.com/Lookyloo/lookyloo-models";
-    changelog = "https://github.com/Lookyloo/lookyloo-models/releases/tag/v${finalAttrs.src.tag}";
+    changelog = "https://github.com/Lookyloo/lookyloo-models/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
