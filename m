From: "Filippo-Galli" <filippo.galli.cr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.cloudpickle: 3.1.2 -> 3.1.3
Date: Sat, 12 Dec 2026 15:19:20 +0000
Message-ID: <601400.patch.32bb82f27e3c@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/32bb82f27e3cabdc9987516678808af9276063b0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151920.aGfZWzfNU-AM3iBktyoyXZ4y-VWfXhf7qr7RpS8NxHg@z>

---
 .../python-modules/cloudpickle/default.nix         | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cloudpickle/default.nix b/pkgs/development/python-modules/cloudpickle/default.nix
index 9905acef56e2..55a7d3e7984d 100644
--- a/pkgs/development/python-modules/cloudpickle/default.nix
+++ b/pkgs/development/python-modules/cloudpickle/default.nix
@@ -7,24 +7,26 @@
   flit-core,
 
   # tests
+  psutil,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cloudpickle";
-  version = "3.1.2";
+  version = "3.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloudpipe";
     repo = "cloudpickle";
-    tag = "v${version}";
-    hash = "sha256-BsCOEpNCNqq8PS+SdbzF1wq0LXEmtcHJs0pdt2qFw/w=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3GEmsJ/tFaVCcXsldYrItZJ2gE7Z2tPYrzdk+zVzlnU=";
   };
 
   build-system = [ flit-core ];
 
   nativeCheckInputs = [
+    psutil
     pytestCheckHook
   ];
 
@@ -37,7 +39,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/cloudpipe/cloudpickle/blob/${src.tag}/CHANGES.md";
+    changelog = "https://github.com/cloudpipe/cloudpickle/blob/${finalAttrs.src.rev}/CHANGES.md";
     description = "Extended pickling support for Python objects";
     homepage = "https://github.com/cloudpipe/cloudpickle";
     license = lib.licenses.bsd3;
@@ -45,4 +47,4 @@ buildPythonPackage rec {
       lib.maintainers.Filippo-Galli
     ];
   };
-}
+})
