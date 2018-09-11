From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/37] pythonPackages.fasteners: refactor move to python-modules
Date: Tue, 11 Sep 2018 17:07:33 +0000
Message-ID: <46531.patch.d4c3b1015586@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/d4c3b10155863be470abbbd53492746d994f8191
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - fetchPypi
 - add license
---
 .../python-modules/fasteners/default.nix      | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 24 +--------------
 2 files changed, 30 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/development/python-modules/fasteners/default.nix

diff --git a/pkgs/development/python-modules/fasteners/default.nix b/pkgs/development/python-modules/fasteners/default.nix
new file mode 100644
index 000000000000..82adb5594d7e
--- /dev/null
+++ b/pkgs/development/python-modules/fasteners/default.nix
@@ -0,0 +1,29 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, six
+, monotonic
+, futures
+, testtools
+, isPy3k
+}:
+
+buildPythonPackage rec {
+  pname = "fasteners";
+  version = "0.14.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "427c76773fe036ddfa41e57d89086ea03111bbac57c55fc55f3006d027107e18";
+  };
+
+  checkInputs = [ testtools ] ++ stdenv.lib.optionals (!isPy3k) [ futures ];
+  propagatedBuildInputs = [ six monotonic ];
+
+  meta = with stdenv.lib; {
+    description = "A python package that provides useful locks";
+    homepage = https://github.com/harlowja/fasteners;
+    license = licenses.asl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da186e16fd03..3bd328edbaab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8786,29 +8786,7 @@ in {
     };
   };
 
-  fasteners = buildPythonPackage rec {
-    name = "fasteners-${version}";
-    version = "0.14.1";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/f/fasteners/${name}.tar.gz";
-      sha256 = "063y20kx01ihbz2mziapmjxi2cd0dq48jzg587xdsdp07xvpcz22";
-    };
-
-    propagatedBuildInputs = with self; [ six monotonic testtools ];
-
-    checkPhase = ''
-      ${python.interpreter} -m unittest discover
-    '';
-    # Tests are written for Python 3.x only (concurrent.futures)
-    doCheck = isPy3k;
-
-
-    meta = with stdenv.lib; {
-      description = "Fasteners";
-      homepage = https://github.com/harlowja/fasteners;
-    };
-  };
+  fasteners = callPackage ../development/python-modules/fasteners { };
 
   aioeventlet = buildPythonPackage rec {
     name = "aioeventlet-${version}";
