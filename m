From: "Dario Bertini" <berdario@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add mypy type checker for Python
Date: Sun, 18 Sep 2016 20:32:51 +0000
Message-ID: <18744.patch.7f4f43d87fcc@nixpkgs.nixlore.dev>
In-Reply-To: <18744@nixpkgs.nixlore.dev>
References: <18744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18744/commits/7f4f43d87fcc9a18e8206593ab6c3414f5d3ce7a
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3bbf8a0e0e04..501ed1189176 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14202,6 +14202,24 @@ in modules // {
     '';
   };
 
+  mypy = pkgs.python35Packages.buildPythonPackage rec {
+    name = "mypy-lang-0.4.4";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/m/mypy-lang/${name}.tar.gz";
+      sha256 = "a17347f3688764db0f5ac090760260beac8ffb6a4be2db949fd3743c15467a08";
+    };
+
+    # tests are not shipped in the tarball
+    doCheck = false;
+
+    meta = {
+      homepage = http://www.mypy-lang.org/;
+      description = "Optional static typing for Python";
+      license = licenses.mit;
+    };
+  };
+
   MySQL_python = buildPythonPackage rec {
     name = "MySQL-python-1.2.5";
 
