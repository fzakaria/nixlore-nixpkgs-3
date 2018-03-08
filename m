From: "Luke Amdor" <luke.amdor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pythonPackages.humanfriendly: init at 4.8
Date: Thu, 08 Mar 2018 14:51:16 +0000
Message-ID: <36528.patch.0ae7857f1b37@nixpkgs.nixlore.dev>
In-Reply-To: <36528@nixpkgs.nixlore.dev>
References: <36528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36528/commits/0ae7857f1b37e268897596f263a2904e654ff2b7
X-GitHub-Login: lamdor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Necessary for azure-cli python packages
---
 pkgs/top-level/python-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4301deac0d3..bde354a17ddd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4749,6 +4749,23 @@ in {
 
   hglib = callPackage ../development/python-modules/hglib {};
 
+  humanfriendly = buildPythonPackage rec {
+    pname = "humanfriendly";
+    version = "4.8";
+    format = "wheel";
+    src = fetchPypi {
+      inherit pname version format;
+      sha256 = "073b52s6kz1q3qn2n9wmv3ikh6q5xbn0shlcpcy8xv2bh371cysq";
+    };
+    propagatedBuildInputs = with self; [ monotonic ];
+    meta = {
+      description = "Human friendly output for text interfaces using Python";
+      homepage =  https://humanfriendly.readthedocs.io;
+      license = licenses.mit;
+      maintainers = with maintainers; [ rubbish ];
+    };
+  };
+
   humanize = buildPythonPackage rec {
     version = "0.5.1";
     name = "humanize-${version}";
