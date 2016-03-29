From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] shinken: init at 2.4.3
Date: Tue, 29 Mar 2016 03:25:33 +0000
Message-ID: <14283.patch.52882be0c01e@nixpkgs.nixlore.dev>
In-Reply-To: <14283@nixpkgs.nixlore.dev>
References: <14283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14283/commits/52882be0c01e5054391b23e00fc31a8aa142e585
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First step in providing proper support for Shinken in NixOS.
---
 pkgs/top-level/python-packages.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd109462dd55..5a4ca48a8981 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9165,6 +9165,32 @@ in modules // {
     };
   };
 
+  shinken = buildPythonPackage rec {
+    version = "2.4.3";
+    name = "Shinken-${version}";
+    disabled = isPy3k; # Shinken does not yet support python3
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/S/Shinken/${name}.tar.gz";
+      sha256 = "1hxbnxlk2bacb7p6lim9kqy50581m0d3p3y6b9hw0x800lfk0y6q";
+    };
+
+    dontStrip = true; # no binaries to strip, so the build process generates lots of warnings
+
+    # missing: logging tagging
+
+    propagatedBuildInputs = with self; [
+      arrow bottle cffi cherrypy django paramiko pycurl pymongo pyopenssl
+    ];
+
+    meta = {
+      homepage = http://www.shinken-monitoring.org/;
+      description = "A monitoring framework compatible with Nagios configuration and plugins.";
+      license = licenses.agpl3;
+      maintainers = with maintainers; [ peterhoeg ];
+    };
+  };
+
   flexget = buildPythonPackage rec {
     version = "1.2.337";
     name = "FlexGet-${version}";
