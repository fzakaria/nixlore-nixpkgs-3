From: "Luke Amdor" <luke.amdor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pythonPackages.sshtunnel: init at 0.1.3
Date: Thu, 08 Mar 2018 14:51:18 +0000
Message-ID: <36528.patch.fa9e2bd7e3f3@nixpkgs.nixlore.dev>
In-Reply-To: <36528@nixpkgs.nixlore.dev>
References: <36528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36528/commits/fa9e2bd7e3f33d71b3712ae1c1a56d706d5fd0a9
X-GitHub-Login: lamdor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Necessary for azure-cli python packages
---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9192033b075c..6cec6f7f5e18 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6367,6 +6367,25 @@ in {
 
   schema = callPackage ../development/python-modules/schema {};
 
+  sshtunnel = buildPythonPackage rec {
+    pname = "sshtunnel";
+    version = "0.1.3";
+    format = "wheel";
+    src = fetchPypi {
+      inherit pname version format;
+      sha256 = "0mprg3fbl3pn861vxm1206jsyplh17lr3j1bcxmin8vhiggpyg4f";
+    };
+    propagatedBuildInputs = with self; [
+      paramiko
+    ];
+    meta = {
+      description = "Pure python SSH tunnels";
+      homepage =  https://github.com/pahaz/sshtunnel/;
+      license = licenses.mit;
+      maintainers = with maintainers; [ rubbish ];
+    };
+  };
+
   stem = buildPythonPackage rec {
     name = "stem-${version}";
     version = "1.6.0";
