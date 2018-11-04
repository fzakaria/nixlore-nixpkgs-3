From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python.pkgs.cached-property: 1.4.2 -> 1.5.1
Date: Sun, 04 Nov 2018 10:45:04 +0000
Message-ID: <49741.patch.b2d56e7defba@nixpkgs.nixlore.dev>
In-Reply-To: <49741@nixpkgs.nixlore.dev>
References: <49741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49741/commits/b2d56e7defbad4d000ec6e3702f2885c844628eb
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/cached-property/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cached-property/default.nix b/pkgs/development/python-modules/cached-property/default.nix
index 924ce07c8e78..3a3e6d1e6dd9 100644
--- a/pkgs/development/python-modules/cached-property/default.nix
+++ b/pkgs/development/python-modules/cached-property/default.nix
@@ -7,20 +7,21 @@
 
 buildPythonPackage rec {
   pname = "cached-property";
-  version = "1.4.2";
+  version = "1.5.1";
 
   # conftest.py is missing in PyPI tarball
   src = fetchFromGitHub {
     owner = "pydanny";
     repo = pname;
     rev = version;
-    sha256 = "0gjmgfilhljkx2b60cjikwh55jg2jwxhwi8hgkrzdnzk465ywhrw";
+    sha256 = "0xh0pwmiikx0il9nnfyf034ydmlw6992s0d209agd9j5d3s2k5q6";
   };
 
   checkInputs = [ pytest freezegun ];
 
+  # https://github.com/pydanny/cached-property/issues/131
   checkPhase = ''
-    py.test
+    py.test -k "not test_threads_ttl_expiry"
   '';
 
   meta = {
