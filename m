From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "shinken: init at 2.4.3"
Date: Tue, 29 Mar 2016 03:25:35 +0000
Message-ID: <14283.patch.76aca1993f0f@nixpkgs.nixlore.dev>
In-Reply-To: <14283@nixpkgs.nixlore.dev>
References: <14283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14283/commits/76aca1993f0ff5f351a8b5430052894d4d6b5845
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 52882be0c01e5054391b23e00fc31a8aa142e585.
---
 pkgs/top-level/python-packages.nix | 26 --------------------------
 1 file changed, 26 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5a4ca48a8981..dd109462dd55 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9165,32 +9165,6 @@ in modules // {
     };
   };
 
-  shinken = buildPythonPackage rec {
-    version = "2.4.3";
-    name = "Shinken-${version}";
-    disabled = isPy3k; # Shinken does not yet support python3
-
-    src = pkgs.fetchurl {
-      url = "https://pypi.python.org/packages/source/S/Shinken/${name}.tar.gz";
-      sha256 = "1hxbnxlk2bacb7p6lim9kqy50581m0d3p3y6b9hw0x800lfk0y6q";
-    };
-
-    dontStrip = true; # no binaries to strip, so the build process generates lots of warnings
-
-    # missing: logging tagging
-
-    propagatedBuildInputs = with self; [
-      arrow bottle cffi cherrypy django paramiko pycurl pymongo pyopenssl
-    ];
-
-    meta = {
-      homepage = http://www.shinken-monitoring.org/;
-      description = "A monitoring framework compatible with Nagios configuration and plugins.";
-      license = licenses.agpl3;
-      maintainers = with maintainers; [ peterhoeg ];
-    };
-  };
-
   flexget = buildPythonPackage rec {
     version = "1.2.337";
     name = "FlexGet-${version}";
