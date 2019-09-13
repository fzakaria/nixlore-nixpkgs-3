From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.dyndnsc: init at 0.5.1
Date: Fri, 13 Sep 2019 13:36:00 +0000
Message-ID: <68663.patch.26e98dd9ba01@nixpkgs.nixlore.dev>
In-Reply-To: <68663@nixpkgs.nixlore.dev>
References: <68663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68663/commits/26e98dd9ba0153dfba5341577e5d9052f174f194
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/dyndns/dyndnsc/default.nix     | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/networking/dyndns/dyndnsc/default.nix

diff --git a/pkgs/applications/networking/dyndns/dyndnsc/default.nix b/pkgs/applications/networking/dyndns/dyndnsc/default.nix
new file mode 100644
index 000000000000..510cbc59ad8d
--- /dev/null
+++ b/pkgs/applications/networking/dyndns/dyndnsc/default.nix
@@ -0,0 +1,40 @@
+{ lib, buildPythonPackage, fetchPypi, isPy27, pytestrunner, setuptools, daemonocle, dnspython
+, netifaces, requests, bottle, pytest, ndg-httpsclient, ipy, mock }:
+
+buildPythonPackage rec {
+  pname = "dyndnsc";
+  version = "0.5.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1p8dgfhvks1bjvq8gww4yvi3g8fam2m5irirkf7xjhs8g38r8bjb";
+  };
+  postPatch = ''
+    # loosen some dependency requirements
+    substituteInPlace setup.py \
+      --replace "pytest>=3.2.5,<5.0.0" "pytest>=3.2.5" \
+      --replace '"argparse",' "" \
+      --replace "bottle==" "bottle>="
+
+    # skip test that needs internet
+    substituteInPlace dyndnsc/tests/detector/test_dnswanip.py \
+      --replace "def test_dnswanip_detector_ipv4" "@pytest.mark.skip"$'\n'"    def test_dnswanip_detector_ipv4"
+  '';
+
+  nativeBuildInputs = [ pytestrunner ];
+
+  propagatedBuildInputs = [ daemonocle dnspython netifaces requests setuptools ]
+    ++ lib.optionals isPy27 [ ndg-httpsclient ipy ];
+
+  checkInputs = [ bottle pytest ] ++ lib.optional isPy27 mock;
+
+  # Some of the tests use localhost networking.
+  __darwinAllowLocalNetworking = true;
+
+  meta = with lib; {
+    description = "Dynamic dns update client written in Python";
+    homepage = "https://github.com/infothrill/python-dyndnsc";
+    license = licenses.mit;
+    maintainers = with maintainers; [ b4dm4n ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a315698ccd95..827f56ee734b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2759,6 +2759,8 @@ in
 
   dvtm-unstable = callPackage ../tools/misc/dvtm/unstable.nix {};
 
+  dyndnsc = python3Packages.callPackage ../applications/networking/dyndns/dyndnsc { };
+
   ecmtools = callPackage ../tools/cd-dvd/ecm-tools { };
 
   e2tools = callPackage ../tools/filesystems/e2tools { };
