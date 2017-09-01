From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] cherrypy: 8.7.0 -> 10.2.2
Date: Fri, 01 Sep 2017 16:39:57 +0000
Message-ID: <28858.patch.4452a68a3a3f@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/4452a68a3a3f6daff14f657b68eee6cd6e439cf7
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7aa3cd1c085..884c88f802f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2793,17 +2793,17 @@ in {
 
   cherrypy = buildPythonPackage (rec {
     name = "cherrypy-${version}";
-    version = "8.7.0";
+    version = "10.2.2";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/C/CherryPy/CherryPy-${version}.tar.gz";
-      sha256 = "cbf418bf46458a67eb841944f2d414c23bf59d090baf2a28704bd67243e6a79f";
+      sha256 = "1y4gx8zg4s1awvz52vagrkq51s1k6djan598sbapyp3nvws37n9j";
     };
 
     # wsgiserver.ssl_pyopenssl is broken on py3k.
     doCheck = !isPy3k;
     buildInputs = with self; [ pytest setuptools_scm pytestrunner ];
-    propagatedBuildInputs = with self; [ six ];
+    propagatedBuildInputs = with self; [ six cheroot portend ];
 
     meta = {
       homepage = "http://www.cherrypy.org";
