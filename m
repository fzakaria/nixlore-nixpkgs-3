From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add python deis package
Date: Thu, 13 Nov 2014 09:56:02 +0000
Message-ID: <4973.patch.5c63082b94af@nixpkgs.nixlore.dev>
In-Reply-To: <4973@nixpkgs.nixlore.dev>
References: <4973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4973/commits/5c63082b94affc2810218964c9fb30e9541c99bc
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    |  2 ++
 pkgs/top-level/python-packages.nix | 49 ++++++++++++++++++++++++++++--
 2 files changed, 49 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b2f09a924f6..ee9f2eeaeae0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -974,6 +974,8 @@ let
 
   ddrescue = callPackage ../tools/system/ddrescue { };
 
+  deis = pythonPackages.deis;
+
   deluge = pythonPackages.deluge;
 
   desktop_file_utils = callPackage ../tools/misc/desktop-file-utils { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9bf5d5b3e978..f9d549e19b95 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2519,6 +2519,12 @@ let
       sha256 = "105swvzshgn3g6bjwk67xd8pslnhpxwa63mdsw6cl4c7cjp2blx9";
     };
 
+    preInstall = ''
+      # see https://bitbucket.org/pypa/setuptools/issue/130/install_data-doesnt-respect-prefix
+      ${python}/bin/${python.executable} setup.py install_data --install-dir=$out --root=$out
+      sed -i '/ = data_files/d' setup.py
+    '';
+
     propagatedBuildInputs = with self; [ python python_fedora wrapPython ];
     postInstall = "mv $out/bin/fedpkg $out/bin/fedora-cert-fedpkg";
     doCheck = false;
@@ -7998,7 +8004,7 @@ let
     name = "requests-1.2.3";
 
     src = pkgs.fetchurl {
-      url = "http://pypi.python.org/packages/source/r/requests/${name}.tar.gz";
+      url = "https://pypi.python.org/packages/source/r/requests/${name}.tar.gz";
       md5 = "adbd3f18445f7fe5e77f65c502e264fb";
     };
 
@@ -8013,7 +8019,7 @@ let
     name = "requests-2.4.3";
 
     src = pkgs.fetchurl {
-      url = "http://pypi.python.org/packages/source/r/requests/${name}.tar.gz";
+      url = "https://pypi.python.org/packages/source/r/requests/${name}.tar.gz";
       md5 = "02214b3a179e445545de4b7a98d3dd17";
     };
 
@@ -12197,4 +12203,43 @@ let
     };
   };
 
+  deis = buildPythonPackage rec {
+    name = "deis-1.0.0";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/d/deis/${name}.tar.gz";
+      md5 = "cc57873a3b60eb94f0c668d95050bf96";
+    };
+
+    propagatedBuildInputs = with self; [
+      docopt
+      dateutil
+      requests2
+      termcolor
+    ];
+
+    meta = with stdenv.lib; {
+      description = "Deis Client";
+      homepage = http://deis.io;
+      maintainers = [ stdenv.lib.maintainers.manveru ];
+      license = licenses.asl20;
+    };
+  };
+
+
+  docopt = buildPythonPackage rec {
+    name = "docopt-0.6.2";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/d/docopt/${name}.tar.gz";
+      md5 = "4bc74561b37fad5d3e7d037f82a4c3b1";
+    };
+
+    meta = with stdenv.lib; {
+      description = "``docopt`` creates *beautiful* command-line interfaces";
+      homepage = http://docopt.org;
+      license = licenses.mit;
+    };
+  };
+
 }); in pythonPackages
