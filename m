From: "Mikael Brockman" <mikael@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] awslogs: init at 0.5
Date: Mon, 05 Dec 2016 12:43:04 +0000
Message-ID: <20921.patch.25cdf8eefb42@nixpkgs.nixlore.dev>
In-Reply-To: <20921@nixpkgs.nixlore.dev>
References: <20921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20921/commits/25cdf8eefb429acd4a1498072ea6115b5307fc36
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 122042072755..9a8e25f8fcb0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1542,6 +1542,27 @@ in {
     };
   };
 
+  awslogs = buildPythonPackage rec {
+    name = "awslogs-${version}";
+    version = "0.5";
+    src = pkgs.fetchurl {
+      url = "https://github.com/jorgebastida/awslogs/archive/0.5.tar.gz";
+      sha256 = "1hhvxsr8ishz645wv3r6px1652qqlaxrpxhcgf82q29h6w3ydsmk";
+    };
+
+    doCheck = false;
+
+    propagatedBuildInputs = with self; [
+      boto3 termcolor dateutil docutils
+    ];
+
+    meta = {
+      homepage = https://github.com/jorgebastida/awslogs;
+      description = "AWS CloudWatch logs for Humans";
+      license = licenses.bsd3;
+    };
+  };
+
   aws_shell = buildPythonPackage rec {
     name = "aws-shell-${version}";
     version = "0.1.1";
