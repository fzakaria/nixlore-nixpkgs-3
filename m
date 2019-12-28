From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] pythonPackages.mixpanel: 4.0.2 -> 4.5.0
Date: Sat, 28 Dec 2019 09:25:25 +0000
Message-ID: <76597.patch.3d6b2cb6367a@nixpkgs.nixlore.dev>
In-Reply-To: <76597@nixpkgs.nixlore.dev>
References: <76597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76597/commits/3d6b2cb6367a3548a87435b5616179314cd7b956
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It now works on python2 and python3
---
 .../python-modules/mixpanel/default.nix       | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/mixpanel/default.nix b/pkgs/development/python-modules/mixpanel/default.nix
index e770eedbfc31..5e22d1ef078d 100644
--- a/pkgs/development/python-modules/mixpanel/default.nix
+++ b/pkgs/development/python-modules/mixpanel/default.nix
@@ -1,30 +1,30 @@
 { stdenv
 , buildPythonPackage
-, fetchzip
-, pytest
-, mock
+, fetchPypi
+
+# Python Dependencies
 , six
-, isPy3k
 }:
 
 buildPythonPackage rec {
-  version = "4.0.2";
   pname = "mixpanel";
-  disabled = isPy3k;
+  version = "4.5.0";
 
-  src = fetchzip {
-    url = "https://github.com/mixpanel/mixpanel-python/archive/${version}.zip";
-    sha256 = "0yq1bcsjzsz7yz4rp69izsdn47rvkld4wki2xmapp8gg2s9i8709";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0p446i5y70mm23qlqjnhayksxpwymji334brcv3vw3rrr6xmwfdb";
   };
 
-  checkInputs = [ pytest mock ];
   propagatedBuildInputs = [ six ];
-  checkPhase = "py.test tests.py";
+  doCheck = false;
 
   meta = with stdenv.lib; {
     homepage = https://github.com/mixpanel/mixpanel-python;
     description = ''This is the official Mixpanel Python library'';
     license = licenses.asl20;
+    maintainers = with maintainers; [
+      kamadorueda
+    ];
   };
 
 }
