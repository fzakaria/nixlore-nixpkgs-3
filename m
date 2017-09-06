From: "James D. Trotter" <james@simula.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] scitools: init at 0.9.0
Date: Wed, 06 Sep 2017 20:06:09 +0000
Message-ID: <29059.patch.7827f1fa5f34@nixpkgs.nixlore.dev>
In-Reply-To: <29059@nixpkgs.nixlore.dev>
References: <29059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29059/commits/7827f1fa5f34babcbb0c3ebbab04bf145ec04b4a
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scitools/default.nix       | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/scitools/default.nix

diff --git a/pkgs/development/python-modules/scitools/default.nix b/pkgs/development/python-modules/scitools/default.nix
new file mode 100644
index 000000000000..de319ed016be
--- /dev/null
+++ b/pkgs/development/python-modules/scitools/default.nix
@@ -0,0 +1,20 @@
+{lib, fetchurl, python, buildPythonPackage, numpy, matplotlib}:
+
+buildPythonPackage rec {
+  pname = "scitools";
+  version = "0.9.0";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/hplgit/scitools/archive/scitools-${version}.tar.gz";
+    sha256 = "1aj3i56aim542krynza46plxbci7dfhq9rq7hwfw4946rjbm3klc";
+  };
+
+  buildInputs = [ matplotlib ];
+  propagatedBuildInputs = [ numpy ];
+
+  meta = {
+    description = "Python library for scientific computing";
+    homepage = https://github.com/hplgit/scitools;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c811c057779..96f3a2207747 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20085,6 +20085,8 @@ in {
     inherit (pkgs) gfortran glibcLocales;
   };
 
+  scitools = callPackage ../development/python-modules/scitools { };
+
   scripttest = buildPythonPackage rec {
     version = "1.3";
     name = "scripttest-${version}";
