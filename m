From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/25] fix pytest-testmon derivation for all Python versions
Date: Wed, 12 Jun 2019 02:04:38 +0000
Message-ID: <63007.patch.5acf8a9cfd85@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007/commits/5acf8a9cfd8517dcf257a792910b302e9c77a4f1
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-testmon/default.nix        | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
index ed75449094df..3a7ac05d0a20 100644
--- a/pkgs/development/python-modules/pytest-testmon/default.nix
+++ b/pkgs/development/python-modules/pytest-testmon/default.nix
@@ -9,20 +9,18 @@
 buildPythonPackage rec {
   pname = "pytest-testmon";
   version = "0.9.16";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "df00594e55f8f8f826e0e345dc23863ebac066eb749f8229c515a0373669c5bb";
   };
 
-  doCheck = false; # tests written in Python 2; library compiles and runs properly otherwise.
-  buildInputs = with pkgs; [ glibcLocales ];
-  propagatedBuildInputs = with pythonPackages; [ pytest coverage ];
-  preConfigure = ''
-    export LC_ALL="en_US.UTF-8"
+  buildInputs = with pythonPackages; [ pytest coverage ];
+  checkPhase = ''
+    pytest test
   '';
-  
+  doCheck = false;
+
   meta = with lib; {
     homepage = "https://github.com/tarpas/pytest-testmon/";
     description = "This is a py.test plug-in which automatically selects and re-executes only tests affected by recent changes";
