From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] works with buildEnv but order matters for PYTHONPATH
Date: Tue, 25 Oct 2016 20:36:51 +0000
Message-ID: <19870.patch.7ea92fc664df@nixpkgs.nixlore.dev>
In-Reply-To: <19870@nixpkgs.nixlore.dev>
References: <19870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19870/commits/7ea92fc664df5bb14b5811be8a1839b9c81d854e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotlib/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index aa83d8a8300f..6138fb2418c7 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -80,8 +80,11 @@ buildPythonPackage rec {
   postFixup = ''
     mkdir -p $tests/${python.sitePackages}/matplotlib/tests
     mv $out/${python.sitePackages}/matplotlib/tests $tests/${python.sitePackages}/matplotlib/
+    echo "from pkgutil import extend_path; __path__ = extend_path(__path__, __name__)" >> "$out/${python.sitePackages}/matplotlib/__init__.py"
+    echo "from pkgutil import extend_path; __path__ = extend_path(__path__, __name__)" > "$tests/${python.sitePackages}/matplotlib/__init__.py"
     mkdir -p $tests/nix-support
     echo $out > $tests/nix-support/propagated-native-build-inputs
+    export PYTHONPATH="$tests/${python.sitePackages}:$PYTHONPATH"
   '';
 
   outputs = [ "out" "tests" ];
