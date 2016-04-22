From: "=" <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oger: init at 1.1.3
Date: Fri, 22 Apr 2016 22:38:40 +0000
Message-ID: <14905.patch.32394a3cd788@nixpkgs.nixlore.dev>
In-Reply-To: <14905@nixpkgs.nixlore.dev>
References: <14905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14905/commits/32394a3cd788e6d4b3f390bd26b6e5ff3021a35d
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08720c93c2c7..f3088bb64ea6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3932,17 +3932,18 @@ in modules // {
   };
 
   MDP = buildPythonPackage rec {
-    version = "0.1.0";
+    version = "3.5";
     name = "MDP-${version}";
 
     src = pkgs.fetchurl {
-      url = https://pypi.python.org/packages/source/M/MDP/MDP-3.5.tar.gz;
+      url = "https://pypi.python.org/packages/source/M/MDP/${name}.tar.gz";
       sha256 = "0aw1zxmyvx6gfmmnixbqmdaah28jl7rmqkzhxv53091asc23iw9k";
     };
 
+    buildInputs = with self; [ pytest ];
     propagatedBuildInputs = with self; [ future numpy ];
 
-    doCheck = false;
+    doCheck = true;
 
     meta = {
       description = "Library for building complex data processing software by combining widely used machine learning algorithms";
@@ -6795,6 +6796,25 @@ in modules // {
     };
   };
 
+  oger = buildPythonPackage rec {
+    name = "oger-${version}";
+    version = "1.1.3";
+    src = pkgs.fetchurl {
+      url = "http://organic.elis.ugent.be/sites/organic.elis.ugent.be/files/Oger-${version}.tar.gz";
+      sha256 = "1k02ys812lz0x0yymljp102amkm8bvfgqsrphnk235xbcrb0akg5";
+    };
+
+    propagatedBuildInputs = with self; [ MDP scipy numpy matplotlib ];
+
+    meta = {
+      homepage = http://organic.elis.ugent.be/organic/engine;
+      description = "Rapidly build, train, and evalue modular learning architectures";
+      maintainers = with maintainers; [ nico202 ];
+      license = licenses.lgpl3;
+    };
+  };
+		  
+
   pathtools = buildPythonPackage rec {
     name = "pathtools-${version}";
     version = "0.1.2";
