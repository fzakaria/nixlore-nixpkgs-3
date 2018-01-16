From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.nimfa: init at 1.3.1
Date: Tue, 16 Jan 2018 03:41:05 +0000
Message-ID: <33918.patch.0d54f987daa3@nixpkgs.nixlore.dev>
In-Reply-To: <33918@nixpkgs.nixlore.dev>
References: <33918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33918/commits/0d54f987daa30407e127ee9cc1fd4af8b406aef9
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 10705d02d6bc..8f8672e4ec88 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11343,6 +11343,28 @@ in {
 
   nilearn = callPackage ../development/python-modules/nilearn {};
 
+  nimfa = buildPythonPackage rec {
+    pname = "nimfa";
+    version = "1.3.1";
+    name = "${pname}-${version}";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/n/${pname}/${name}.tar.gz";
+      sha256 = "05d0m5n96bg6wj94r7m1har48f93797gk5v9s62zdv7x83a6n6j5";
+    };
+
+    propagatedBuildInputs = with self; [ numpy scipy ];
+    buildInputs = with self; [ matplotlib pytest ];
+    doCheck = false; # errors
+
+    meta = with pkgs.stdenv.lib; {
+      description = "Nonnegative matrix factorization library";
+      homepage = "http://nimfa.biolab.si";
+      license = licenses.bsd3;
+      maintainers = with maintainers; [ ashgillman ];
+    };
+  };
+
   nipy = buildPythonPackage rec {
     version = "0.4.0";
     name = "nipy-${version}";
