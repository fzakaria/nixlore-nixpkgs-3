From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.property-cached: init at 1.6.3
Date: Tue, 04 Feb 2020 11:14:24 +0000
Message-ID: <79211.patch.67a6e6a90961@nixpkgs.nixlore.dev>
In-Reply-To: <79211@nixpkgs.nixlore.dev>
References: <79211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79211/commits/67a6e6a90961796a97d0c5642539cec368f3dcc6
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../property-cached/default.nix               | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100755 pkgs/development/python-modules/property-cached/default.nix

diff --git a/pkgs/development/python-modules/property-cached/default.nix b/pkgs/development/python-modules/property-cached/default.nix
new file mode 100755
index 000000000000..339fb09eeff1
--- /dev/null
+++ b/pkgs/development/python-modules/property-cached/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildPythonPackage, fetchPypi, setuptools, freezegun }:
+
+buildPythonPackage rec {
+  pname = "property-cached";
+  version = "1.6.3";
+  
+  src = fetchPypi {
+    inherit pname version;
+    extension = "zip";
+    sha256 = "614b6972e279d981b7bccabd0b1ce4601c1739a6eb9905fd79a9c485fb20a1e0";
+  };
+
+  propagatedBuildInputs = [ setuptools ];
+  
+  checkInputs = [ freezegun ];
+
+  # freezegun 3.11 broke test_threads_ttl_expiry (tests.test_cached_property.TestCachedPropertyWithTTL)
+  patchPhase = ''
+    substituteInPlace tests/test_cached_property.py --replace 'self.assert_cached(check, 2 * num_threads)' 'self.assert_cached(check, num_threads + 1)'
+  '';
+  
+  meta = with lib; {
+    description = "Decorator for caching properties in classes";
+    homepage = "https://github.com/althonos/property-cached/";
+    license = licenses.bsdOriginal;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..3d4be51a8627 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4736,6 +4736,8 @@ in {
 
   prettytable = callPackage ../development/python-modules/prettytable { };
 
+  property-cached = callPackage ../development/python-modules/property-cached { };
+
   property-manager = callPackage ../development/python-modules/property-manager { };
 
   prompt_toolkit = let
