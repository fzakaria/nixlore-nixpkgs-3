From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pybind11: refactor remove scipy as test (curcular dependency)
Date: Tue, 31 Dec 2019 21:59:48 +0000
Message-ID: <76755.patch.4cbb0be40e01@nixpkgs.nixlore.dev>
In-Reply-To: <76755@nixpkgs.nixlore.dev>
References: <76755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76755/commits/4cbb0be40e0194e193bdffd97a48b7409f25298c
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybind11/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index 0f386a7c42fe..64710453e84e 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -8,7 +8,6 @@
 , catch
 , numpy
 , eigen
-, scipy
 }:
 
 buildPythonPackage rec {
@@ -55,7 +54,7 @@ buildPythonPackage rec {
   checkInputs = [
     pytest
     numpy
-    scipy
+    # scipy not included due to recursive dependency
   ];
 
   meta = {
