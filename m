From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] awscli: move to pythonPackages
Date: Fri, 03 Aug 2018 17:44:29 +0000
Message-ID: <44418.patch.c901743bee98@nixpkgs.nixlore.dev>
In-Reply-To: <44418@nixpkgs.nixlore.dev>
References: <44418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44418/commits/c901743bee989550a26c4a902fac612ccb428afe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a dependency of aws_shell.
---
 .../python-modules/awscli/default.nix         | 45 +++++++++++++
 pkgs/tools/admin/awscli/default.nix           | 65 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 48 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/development/python-modules/awscli/default.nix
 delete mode 100644 pkgs/tools/admin/awscli/default.nix

diff --git a/pkgs/development/python-modules/awscli/default.nix b/pkgs/development/python-modules/awscli/default.nix
new file mode 100644
index 000000000000..d5545aaba7aa
--- /dev/null
+++ b/pkgs/development/python-modules/awscli/default.nix
@@ -0,0 +1,45 @@
+{ lib, buildPythonApplication, fetchPypi
+, botocore, colorama, docutils, rsa, s3transfer, pyyaml
+, groff, less
+}:
+
+buildPythonPackage rec {
+  pname = "awscli";
+  version = "1.15.66";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "004fbd3bb8932465205675a7de94460b5c2d45ddd6916138a2c867e4d0f2a4c4";
+  };
+
+  # No tests included
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    botocore
+    colorama
+    docutils
+    rsa
+    s3transfer
+    pyyaml
+  ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${groff}/bin:${less}/bin"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/etc/bash_completion.d
+    echo "complete -C $out/bin/aws_completer aws" > $out/etc/bash_completion.d/awscli
+    mkdir -p $out/share/zsh/site-functions
+    mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions
+    rm $out/bin/aws.cmd
+  '';
+
+  meta = with lib; {
+    homepage = https://aws.amazon.com/cli/;
+    description = "Unified tool to manage your AWS services";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ muflax ];
+  };
+}
diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
deleted file mode 100644
index c454cca0ed6f..000000000000
--- a/pkgs/tools/admin/awscli/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ lib
-, python
-, groff
-, less
-}:
-
-let
-  py = python.override {
-    packageOverrides = self: super: {
-      colorama = super.colorama.overridePythonAttrs (oldAttrs: rec {
-        version = "0.3.7";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "0avqkn6362v7k2kg3afb35g4sfdvixjgy890clip4q174p9whhz0";
-        };
-      });
-    };
-  };
-
-in py.pkgs.buildPythonApplication rec {
-  pname = "awscli";
-  version = "1.15.66";
-
-  src = py.pkgs.fetchPypi {
-    inherit pname version;
-    sha256 = "004fbd3bb8932465205675a7de94460b5c2d45ddd6916138a2c867e4d0f2a4c4";
-  };
-
-  # No tests included
-  doCheck = false;
-
-  propagatedBuildInputs = with py.pkgs; [
-    botocore
-    bcdoc
-    s3transfer
-    six
-    colorama
-    docutils
-    rsa
-    pyyaml
-    groff
-    less
-  ];
-
-  postPatch = ''
-    for i in {py,cfg}; do
-      substituteInPlace setup.$i --replace "botocore==1.10.10" "botocore>=1.10.9,<=1.11"
-    done
-  '';
-
-  postInstall = ''
-    mkdir -p $out/etc/bash_completion.d
-    echo "complete -C $out/bin/aws_completer aws" > $out/etc/bash_completion.d/awscli
-    mkdir -p $out/share/zsh/site-functions
-    mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions
-    rm $out/bin/aws.cmd
-  '';
-
-  meta = with lib; {
-    homepage = https://aws.amazon.com/cli/;
-    description = "Unified tool to manage your AWS services";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ muflax ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d151eadf4e3..caadcc73cd4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -567,7 +567,7 @@ with pkgs;
 
   avfs = callPackage ../tools/filesystems/avfs { };
 
-  awscli = callPackage ../tools/admin/awscli { };
+  awscli = with python3Packages; toPythonApplication awscli;
 
   awsebcli = callPackage ../tools/virtualization/awsebcli {};
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 159d791e84fd..ac5627c0664b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -200,6 +200,8 @@ in {
 
   automat = callPackage ../development/python-modules/automat { };
 
+  awscli = callPackage ../development/python-modules/awscli { };
+
   aws-sam-translator = callPackage ../development/python-modules/aws-sam-translator { };
 
   aws-xray-sdk = callPackage ../development/python-modules/aws-xray-sdk { };
