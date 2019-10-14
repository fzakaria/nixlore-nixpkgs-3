From: "Eric Culp" <eculperic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.setuptools: transition from egg to wheel
Date: Mon, 14 Oct 2019 02:51:04 +0000
Message-ID: <71101.patch.a60638572ddd@nixpkgs.nixlore.dev>
In-Reply-To: <71101@nixpkgs.nixlore.dev>
References: <71101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71101/commits/a60638572ddd257b974ecf0afbf4106d99f2e232
X-GitHub-Login: singron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The egg is a zip file. setuptools leaves timestamps in the egg,
which makes the build unreproducible. Unfortunately the files aren't
compressed so the size of setuptools increases to 2.3M from 0.8M
according to `nix path-info -sh`.

With this change, setuptools is reproducible according to

    nix-build -A python37Packages.setuptools --check
---
 .../python-modules/setuptools/default.nix          | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 7bbcb772322d..4e61800fc764 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -20,18 +20,20 @@ buildPythonPackage rec {
     sha256 = "66b86bbae7cc7ac2e867f52dc08a6bd064d938bac59dfec71b9b565dd36d6012";
   };
 
-  # There is nothing to build
-  dontBuild = true;
-
   nativeBuildInputs = [ bootstrapped-pip ];
 
+  buildPhase = ''
+      ${lib.strings.optionalString (!stdenv.hostPlatform.isWindows)
+        "export SETUPTOOLS_INSTALL_WINDOWS_SPECIFIC_FILES=0"}
+      pip wheel --no-cache --no-index .
+  '';
+
   installPhase = ''
       dst=$out/${python.sitePackages}
       mkdir -p $dst
       export PYTHONPATH="$dst:$PYTHONPATH"
-      ${lib.strings.optionalString (!stdenv.hostPlatform.isWindows)
-        "export SETUPTOOLS_INSTALL_WINDOWS_SPECIFIC_FILES=0"}
-      ${python.pythonForBuild.interpreter} setup.py install --prefix=$out
+      mkdir build-tmp
+      pip install --prefix "$out" --ignore-installed --no-cache --no-index --build ./build-tmp ./*.whl
       wrapPythonPrograms
   '';
 
