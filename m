From: "Ron de Bruijn" <ron.debruijn@teampicnic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Upgrade awscli to 1.11.35
Date: Tue, 03 Jan 2017 11:19:33 +0000
Message-ID: <21609.patch.911112b415ff@nixpkgs.nixlore.dev>
In-Reply-To: <21609@nixpkgs.nixlore.dev>
References: <21609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21609/commits/911112b415ff905370ff1d27abb5d87419920f1b
X-GitHub-Login: spy-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 68 ++++++++++++++----------------
 1 file changed, 32 insertions(+), 36 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dee76b8bf29e..8d729fad1e4c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1509,13 +1509,11 @@ in {
 
   awscli = buildPythonPackage rec {
     name = "awscli-${version}";
-    version = "1.11.30";
-
-    namePrefix = "";
-
-    src = pkgs.fetchurl {
+    version = "1.11.35";
+      namePrefix = "";
+      src = pkgs.fetchurl {
       url = "mirror://pypi/a/awscli/${name}.tar.gz";
-      sha256 = "07km02wnjbaf745cs8j6zlwk9c2561l82zvr23a6d3qzs8wwxicf";
+      sha256 = "0k6y8cg311bqak5x9pilg80w6f76dcbzm6xcdrw6rjnk6v4xwy70";
     };
 
     # No tests included
@@ -1533,7 +1531,6 @@ in {
       pkgs.groff
       pkgs.less
     ];
-
     postInstall = ''
       mkdir -p $out/etc/bash_completion.d
       echo "complete -C $out/bin/aws_completer aws" > $out/etc/bash_completion.d/awscli
@@ -1543,12 +1540,11 @@ in {
     '';
 
     meta = {
-      homepage = https://aws.amazon.com/cli/;
-      description = "Unified tool to manage your AWS services";
-      license = stdenv.lib.licenses.asl20;
-      maintainers = with maintainers; [ muflax ];
-    };
-  };
+        homepage = https://aws.amazon.com/cli/;
+        description = "Unified tool to manage your AWS services";
+        license = stdenv.lib.licenses.asl20;
+        maintainers = with maintainers; [ muflax ];
+    };                                                                                                                                     };          
 
   aws_shell = buildPythonPackage rec {
     name = "aws-shell-${version}";
@@ -3074,35 +3070,35 @@ in {
   };
 
   botocore = buildPythonPackage rec {
-    version = "1.4.87"; # This version is required by awscli
-    name = "botocore-${version}";
+      version = "1.4.92"; # This version is required by awscli
+      name = "botocore-${version}";
+      src = pkgs.fetchurl {
+        url = "mirror://pypi/b/botocore/${name}.tar.gz";
+        sha256 = "08rpsfqd2g4iqvi1id8yhmyz2mc299dnr4aikkwjm24rih75p9aj";
+      };
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/b/botocore/${name}.tar.gz";
-      sha256 = "0fga1zjffsn2h50hbw7s4lcv6zwz5dcjgvjncl5y392mhivlrika";
-    };
+      propagatedBuildInputs =
+        [ self.dateutil
+          self.requests2
+          self.jmespath
+        ];
 
-    propagatedBuildInputs =
-      [ self.dateutil
-        self.requests2
-        self.jmespath
-      ];
+      buildInputs = with self; [ docutils mock nose ];
 
-    buildInputs = with self; [ docutils mock nose ];
+      checkPhase = ''
+        nosetests -v
+      '';
 
-    checkPhase = ''
-      nosetests -v
-    '';
+      # Network access
+      doCheck = false;
 
-    # Network access
-    doCheck = false;
-
-    meta = {
-      homepage = https://github.com/boto/botocore;
-      license = "bsd";
-      description = "A low-level interface to a growing number of Amazon Web Services";
+      meta = {
+        homepage = https://github.com/boto/botocore;
+        license = "bsd";
+        description = "A low-level interface to a growing number of Amazon Web Services";
+      };
     };
-  };
+  
 
   bottle = buildPythonPackage rec {
     version = "0.12.11";
