From: "leo60228" <iakornfeld@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mock: disable tests on pypy See https://github.com/testing-cabal/mock/issues/438
Date: Thu, 10 Jan 2019 19:12:56 +0000
Message-ID: <53771.patch.6dc6e8927675@nixpkgs.nixlore.dev>
In-Reply-To: <53771@nixpkgs.nixlore.dev>
References: <53771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53771/commits/6dc6e89276754cbd0235bedd05baf5b86dc58051
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mock/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mock/default.nix b/pkgs/development/python-modules/mock/default.nix
index 142383b8db7e..c86ba9de8bbc 100644
--- a/pkgs/development/python-modules/mock/default.nix
+++ b/pkgs/development/python-modules/mock/default.nix
@@ -6,6 +6,7 @@
 , six
 , pbr
 , python
+, isPyPy
 }:
 
 buildPythonPackage rec {
@@ -20,6 +21,7 @@ buildPythonPackage rec {
   buildInputs = [ unittest2 ];
   propagatedBuildInputs = [ funcsigs six pbr ];
 
+  doCheck = !isPyPy;
   checkPhase = ''
     ${python.interpreter} -m unittest discover
   '';
