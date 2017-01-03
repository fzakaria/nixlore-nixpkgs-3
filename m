From: "spytech" <spy-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix indendation
Date: Tue, 03 Jan 2017 13:21:09 +0000
Message-ID: <21611.patch.c11e5b199b1c@nixpkgs.nixlore.dev>
In-Reply-To: <21611@nixpkgs.nixlore.dev>
References: <21611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21611/commits/c11e5b199b1c0eabce1ac0c31e6f4505396e9461
X-GitHub-Login: spy-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 48 +++++++++++++++---------------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac367901ca83..d3e5a0852011 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1545,7 +1545,8 @@ in {
         description = "Unified tool to manage your AWS services";
         license = stdenv.lib.licenses.asl20;
         maintainers = with maintainers; [ muflax ];
-    };                                                                                                                                     };          
+    };           
+  };          
 
   aws_shell = buildPythonPackage rec {
     name = "aws-shell-${version}";
@@ -3071,35 +3072,34 @@ in {
   };
 
   botocore = buildPythonPackage rec {
-      version = "1.4.92"; # This version is required by awscli
-      name = "botocore-${version}";
-      src = pkgs.fetchurl {
-        url = "mirror://pypi/b/botocore/${name}.tar.gz";
-        sha256 = "08rpsfqd2g4iqvi1id8yhmyz2mc299dnr4aikkwjm24rih75p9aj";
-      };
+    version = "1.4.92"; # This version is required by awscli
+    name = "botocore-${version}";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/b/botocore/${name}.tar.gz";
+      sha256 = "08rpsfqd2g4iqvi1id8yhmyz2mc299dnr4aikkwjm24rih75p9aj";
+    };
 
-      propagatedBuildInputs =
-        [ self.dateutil
-          self.requests2
-          self.jmespath
-        ];
+    propagatedBuildInputs =
+      [ self.dateutil
+        self.requests2
+        self.jmespath
+      ];
 
-      buildInputs = with self; [ docutils mock nose ];
+    buildInputs = with self; [ docutils mock nose ];
 
-      checkPhase = ''
-        nosetests -v
-      '';
+    checkPhase = ''
+      nosetests -v
+    '';
 
-      # Network access
-      doCheck = false;
+    # Network access
+    doCheck = false;
 
-      meta = {
-        homepage = https://github.com/boto/botocore;
-        license = "bsd";
-        description = "A low-level interface to a growing number of Amazon Web Services";
-      };
+    meta = {
+      homepage = https://github.com/boto/botocore;
+      license = "bsd";
+      description = "A low-level interface to a growing number of Amazon Web Services";
     };
-  
+  };
 
   bottle = buildPythonPackage rec {
     version = "0.12.11";
