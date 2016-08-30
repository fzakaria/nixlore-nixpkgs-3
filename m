From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] pythonPackages.breathe: init at 4.2.0
Date: Tue, 30 Aug 2016 03:03:05 +0000
Message-ID: <18105.patch.eb764fdd44e5@nixpkgs.nixlore.dev>
In-Reply-To: <18105@nixpkgs.nixlore.dev>
References: <18105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18105/commits/eb764fdd44e55c416caf3ee5094ae89a94b189f6
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry-picked from b732af00bb42c7c60f32d4645b5f0b424c72b9f5)
---
 .../python-modules/breathe/default.nix        | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/breathe/default.nix

diff --git a/pkgs/development/python-modules/breathe/default.nix b/pkgs/development/python-modules/breathe/default.nix
new file mode 100644
index 000000000000..bf53d3302457
--- /dev/null
+++ b/pkgs/development/python-modules/breathe/default.nix
@@ -0,0 +1,21 @@
+{ lib, fetchurl, buildPythonPackage, docutils, six, sphinx }:
+
+buildPythonPackage rec {
+  name = "breathe-${version}";
+  version = "4.2.0";
+
+  src = fetchurl {
+    url = "mirror://pypi/b/breathe/${name}.tar.gz";
+    md5 = "e35f6ce54485663857129370047f6057";
+  };
+
+  propagatedBuildInputs = [ docutils six sphinx ];
+
+  meta = {
+    homepage = https://github.com/michaeljones/breathe;
+    license = lib.licenses.bsd3;
+    description = "Sphinx Doxygen renderer";
+    inherit (sphinx.meta) platforms;
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e9ea8a14279..05271488a12f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1657,6 +1657,8 @@ in modules // {
     };
   };
 
+  breathe = callPackage ../development/python-modules/breathe { };
+
   caldavclientlibrary-asynk = buildPythonPackage rec {
     version = "asynkdev";
     name = "caldavclientlibrary-asynk-${version}";
