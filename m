From: "Nathaniel Baxter" <nathaniel.baxter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flexget: Use dateutils 1.5 instead of 2.1 for python 2.x support
Date: Wed, 08 Oct 2014 12:35:41 +0000
Message-ID: <4421.patch.11c775d60946@nixpkgs.nixlore.dev>
In-Reply-To: <4421@nixpkgs.nixlore.dev>
References: <4421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4421/commits/11c775d60946f7840fe0ca41e1ec62cd95d981fa
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 ++-------------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6dc42c1da5a..7eb5b89f09ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1848,23 +1848,6 @@ let
     };
   });
 
-  dateutil_2_1 = buildPythonPackage (rec {
-    name = "dateutil-2.1";
-
-    src = fetchurl {
-      url = "http://pypi.python.org/packages/source/p/python-dateutil/python-${name}.tar.gz";
-      sha256 = "1vlx0lpsxjxz64pz87csx800cwfqznjyr2y7nk3vhmzhkwzyqi2c";
-    };
-
-    propagatedBuildInputs = [ pythonPackages.six ];
-
-    meta = {
-      description = "Powerful extensions to the standard datetime module";
-      homepage = http://pypi.python.org/pypi/python-dateutil;
-      license = stdenv.lib.licenses.bsd3;
-    };
-  });
-
   # Buildbot 0.8.7p1 needs dateutil==1.5
   dateutil_1_5 = buildPythonPackage (rec {
     name = "dateutil-1.5";
@@ -3752,7 +3735,7 @@ let
     buildInputs = with self; [ nose ];
     propagatedBuildInputs = with self; [ paver feedparser sqlalchemy pyyaml rpyc
 	    beautifulsoup4 html5lib pyrss2gen pynzb progressbar jinja2 flask
-	    cherrypy requests dateutil_2_1 jsonschema python_tvrage tmdb3
+	    cherrypy requests dateutil_1_5 jsonschema python_tvrage tmdb3
             guessit pathpy
         ]
 	# enable deluge and transmission plugin support, if they're installed
@@ -4217,7 +4200,7 @@ let
     };
 
     propagatedBuildInputs = with self; [
-      dateutil_2_1 requests stevedore babelfish pyyaml
+      dateutil_1_5 requests stevedore babelfish pyyaml
     ];
 
     # A unicode test fails
