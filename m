From: "Marti Serra" <marti.serra.coscollano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.meliae: init at 0.4.0
Date: Tue, 17 Oct 2017 12:35:10 +0000
Message-ID: <30508.patch.6daba7788495@nixpkgs.nixlore.dev>
In-Reply-To: <30508@nixpkgs.nixlore.dev>
References: <30508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30508/commits/6daba7788495e810c1936a51f74c8cedd4f92791
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meliae/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/meliae/default.nix

diff --git a/pkgs/development/python-modules/meliae/default.nix b/pkgs/development/python-modules/meliae/default.nix
new file mode 100644
index 000000000000..a52d695ac814
--- /dev/null
+++ b/pkgs/development/python-modules/meliae/default.nix
@@ -0,0 +1,38 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, cython
+, isPy3k
+, simplejson
+}:
+
+buildPythonPackage rec {
+  pname = "meliae";
+  version = "0.4.0";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "16gcgjzcjlbfarwlj18fn089bz34kzfw8varbzxsi9ma0amijrcp";
+  };
+
+  disabled = isPy3k;
+
+  doCheck = true;
+
+  checkPhase = ''
+    python setup.py build_ext -i
+    python run_tests.py
+  '';
+
+  checkInputs = [ simplejson ];
+
+  propagatedBuildInputs = [ cython ];
+
+  meta = with stdenv.lib; {
+    description = "Python Memory Usage Analyzer";
+    homepage = http://launchpad.net/meliae;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ xvapx ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c2b10003cab..5eae6afd86a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11650,6 +11650,8 @@ in {
     };
   };
 
+  meliae = callPackage ../development/python-modules/meliae {};
+
   memcached = buildPythonPackage rec {
     name = "memcached-1.51";
 
