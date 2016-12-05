From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] awslogs: move out of python-packages.nix
Date: Mon, 05 Dec 2016 12:43:07 +0000
Message-ID: <20921.patch.f1ead25d0d16@nixpkgs.nixlore.dev>
In-Reply-To: <20921@nixpkgs.nixlore.dev>
References: <20921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20921/commits/f1ead25d0d161df4398569e1f6f147f08aab95af
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/awslogs/default.nix | 26 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  1 +
 pkgs/top-level/python-packages.nix         | 24 --------------------
 3 files changed, 27 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/tools/awslogs/default.nix

diff --git a/pkgs/development/tools/awslogs/default.nix b/pkgs/development/tools/awslogs/default.nix
new file mode 100644
index 000000000000..dffef09a5d4a
--- /dev/null
+++ b/pkgs/development/tools/awslogs/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub, pythonPackages }:
+
+pythonPackages.buildPythonApplication rec {
+  name = "awslogs-${version}";
+  version = "0.7";
+
+  src = fetchFromGitHub {
+    owner = "jorgebastida";
+    repo = "awslogs";
+    rev = "${version}";
+    sha256 = "0dqf26h595l1fcnagxi8zsdarsxg3smsihxaqrvnki8fshhfdqsm";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = with pythonPackages; [
+    boto3 termcolor dateutil docutils
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/jorgebastida/awslogs;
+    description = "AWS CloudWatch logs for Humans";
+    maintainers = with maintainers; [ dbrock ];
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1927b7d6e17..35ab14db2015 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -474,6 +474,7 @@ in
   avfs = callPackage ../tools/filesystems/avfs { };
 
   awscli = pythonPackages.awscli; # Should be moved out of python-packages.nix
+  awslogs = callPackage ../development/tools/awslogs { };
 
   aws_shell = python2Packages.aws_shell; # Should be moved out of python-packages.nix
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0bb8502802a2..122042072755 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1542,30 +1542,6 @@ in {
     };
   };
 
-  awslogs = buildPythonPackage rec {
-    name = "awslogs-${version}";
-    version = "0.7";
-    src = pkgs.fetchFromGitHub {
-      owner = "jorgebastida";
-      repo = "awslogs";
-      rev = "${version}";
-      sha256 = "0dqf26h595l1fcnagxi8zsdarsxg3smsihxaqrvnki8fshhfdqsm";
-    };
-
-    doCheck = false;
-
-    propagatedBuildInputs = with self; [
-      boto3 termcolor dateutil docutils
-    ];
-
-    meta = {
-      homepage = https://github.com/jorgebastida/awslogs;
-      description = "AWS CloudWatch logs for Humans";
-      maintainers = with maintainers; [ dbrock ];
-      license = licenses.bsd3;
-    };
-  };
-
   aws_shell = buildPythonPackage rec {
     name = "aws-shell-${version}";
     version = "0.1.1";
