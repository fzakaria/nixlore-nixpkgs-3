From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] pythonPackages.vcstools: init at 0.1.38
Date: Mon, 18 Apr 2016 09:53:52 +0000
Message-ID: <14798.patch.c85e72de4ada@nixpkgs.nixlore.dev>
In-Reply-To: <14798@nixpkgs.nixlore.dev>
References: <14798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14798/commits/c85e72de4adaa91bb20358776add173740377ad3
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4ee10105e09..e2ec4e66588b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22296,6 +22296,27 @@ in modules // {
     };
   };
 
+  vcstools = buildPythonPackage rec {
+    name = "vcstools-${version}";
+    version = "0.1.38";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/v/vcstools/vcstools-${version}.tar.gz";
+      sha256 = "0wmgnrbb0kw3dm1xa0rqlxh5c6lg09s6qqwk3rg97iscx8vvz0lw";
+    };
+
+    propagatedBuildInputs = with self; [ dateutil pyyaml ];
+
+    # No test suite.
+    doCheck = false;
+
+    meta = {
+      description = "VCS/SCM source control library for svn, git, hg, and bzr";
+      homepage = "http://wiki.ros.org/vcstools";
+      license = licenses.bsd3;
+    };
+  };
+
   virtual-display = buildPythonPackage rec {
     name = "PyVirtualDisplay-0.1.5";
 
