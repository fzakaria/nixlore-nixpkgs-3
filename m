From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.github3_py: refactor fix broken package
Date: Fri, 30 Nov 2018 13:29:30 +0000
Message-ID: <51279.patch.5607ee780566@nixpkgs.nixlore.dev>
In-Reply-To: <51279@nixpkgs.nixlore.dev>
References: <51279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51279/commits/5607ee780566fe651f7e48a23c1b472d5e3c69ef
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/github3_py/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/github3_py/default.nix b/pkgs/development/python-modules/github3_py/default.nix
index 23bcb2833b81..7b378660cffa 100644
--- a/pkgs/development/python-modules/github3_py/default.nix
+++ b/pkgs/development/python-modules/github3_py/default.nix
@@ -9,10 +9,10 @@
 , dateutil
 , requests
 , pyopenssl
-, uritemplate_py
+, uritemplate
 , ndg-httpsclient
-, requests_toolbelt
 , pyasn1
+, jwcrypto
 }:
 
 buildPythonPackage rec {
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ unittest2 pytest mock betamax betamax-matchers dateutil ];
-  propagatedBuildInputs = [ requests pyopenssl uritemplate_py ndg-httpsclient requests_toolbelt pyasn1 ];
+  propagatedBuildInputs = [ requests uritemplate dateutil jwcrypto pyopenssl ndg-httpsclient pyasn1 ];
 
   postPatch = ''
     sed -i -e 's/mock ==1.0.1/mock>=1.0.1/' setup.py
