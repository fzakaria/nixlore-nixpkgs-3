From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-packages: Update to bleach 1.5 and fix html5lib version dep
Date: Wed, 28 Dec 2016 02:05:20 +0000
Message-ID: <21450.patch.a4ad7871050b@nixpkgs.nixlore.dev>
In-Reply-To: <21450@nixpkgs.nixlore.dev>
References: <21450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21450/commits/a4ad7871050bee902544e6e35495923e6e5d016d
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index edb81aac60ee..a7dcd799f4c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2808,17 +2808,27 @@ in {
     };
   };
 
+  #needed for bleach v1.5
+  html5lib_0_9999999 = self.html5lib.override rec {
+    name = "html5lib-${version}";
+    version = "0.9999999";
+    src = pkgs.fetchurl {
+      url = "https://github.com/html5lib/html5lib-python/archive/0.9999999.tar.gz";
+      sha256 = "1s6wdbrjzw5jhyfbskf4nj1i5bjpjqq9f89a7r1rl59rhpwmfhhq";
+    };
+  };
+
   bleach = buildPythonPackage rec {
-    version = "v1.4.3";
+    version = "v1.5";
     name = "bleach-${version}";
 
     src = pkgs.fetchurl {
       url = "http://github.com/jsocol/bleach/archive/${version}.tar.gz";
-      sha256 = "0mk8780ilip0m890rapbckngw8k42gca3551kri297pyylr06l5m";
+      sha256 = "1n0si30bwirr4g802i5355lxjcwkh7fkf5mb2z24hhds08yp2s0d";
     };
 
     buildInputs = with self; [ nose ];
-    propagatedBuildInputs = with self; [ six html5lib ];
+    propagatedBuildInputs = with self; [ six html5lib_0_9999999 pytestrunner pytest_303];
 
     meta = {
       description = "An easy, HTML5, whitelisting HTML sanitizer";
@@ -4927,6 +4937,16 @@ in {
     };
   };
 
+  pytest_303 = self.pytest_27.override rec {
+    name = "pytest-3.0.3";
+
+    propagatedBuildInputs = with self; [ hypothesis py ];
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/p/pytest/${name}.tar.gz";
+      sha256 = "1rxydacrdb8s312l3bn0ybrqsjp13abzyim1x21s80386l5504zj";
+    };
+  };
+
   pytest_30 = self.pytest_27.override rec {
     name = "pytest-3.0.4";
 
