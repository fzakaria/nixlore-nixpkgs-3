From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] pythonPackages.pushbullet: move expression
Date: Sun, 08 Apr 2018 01:05:25 +0000
Message-ID: <38586.patch.2ce89603d0d7@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/2ce89603d0d72874b0b9825d432b2f24030f1981
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 127f99e22e23005a6cfcd2ce08b48bd8a9bbb137)
---
 .../python-modules/pushbullet/default.nix           | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pushbullet/default.nix b/pkgs/development/python-modules/pushbullet/default.nix
index 74c0f66b91eb..c9cccc6733be 100644
--- a/pkgs/development/python-modules/pushbullet/default.nix
+++ b/pkgs/development/python-modules/pushbullet/default.nix
@@ -1,24 +1,17 @@
 { lib, buildPythonPackage, fetchPypi
-, requests, websocket_client, python_magic
-, pytest, mock }:
+, requests, websocket_client, python_magic }:
 
 buildPythonPackage rec {
   pname = "pushbullet.py";
-  version = "0.11.0";
+  version = "0.10.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "aa9dc7bb46e083e3497d46241154f12944a8f540e29d150330ca94db0b453b8d";
+    sha256 = "537d3132e1dbc91e31ade4cccf4c7def6f9d48e904a67f341d35b8a54a9be74d";
   };
 
   propagatedBuildInputs = [ requests websocket_client python_magic ];
 
-  checkInputs = [ pytest mock ];
-
-  checkPhase = ''
-    PUSHBULLET_API_KEY="" py.test -k "not test_e2e and not test_auth"
-  '';
-
   meta = with lib; {
     description = "A simple python client for pushbullet.com";
     homepage = https://github.com/randomchars/pushbullet.py;
