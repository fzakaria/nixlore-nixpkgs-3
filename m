From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.mbed-os-tools: init at 0.0.12
Date: Mon, 16 Sep 2019 23:41:28 +0000
Message-ID: <68947.patch.cc36f0135e2d@nixpkgs.nixlore.dev>
In-Reply-To: <68947@nixpkgs.nixlore.dev>
References: <68947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68947/commits/cc36f0135e2dde63e3a51e8d81f65e0288e83961
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mbed-os-tools/default.nix  | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/mbed-os-tools/default.nix

diff --git a/pkgs/development/python-modules/mbed-os-tools/default.nix b/pkgs/development/python-modules/mbed-os-tools/default.nix
new file mode 100644
index 000000000000..31183c11dbce
--- /dev/null
+++ b/pkgs/development/python-modules/mbed-os-tools/default.nix
@@ -0,0 +1,38 @@
+{ lib, buildPythonPackage, fetchPypi
+, appdirs, beautifulsoup4, colorama, fasteners, future, intelhex
+, junit-xml , lockfile, prettytable, pyserial, requests, six
+}:
+
+buildPythonPackage rec {
+  pname = "mbed-os-tools";
+  version = "0.0.12";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0fcgw0mlwapj0sy4dd7lx2z2a6ck2ambx6mymwi0c4sa48n4d8x6";
+  };
+
+  propagatedBuildInputs = [
+    appdirs
+    beautifulsoup4
+    colorama
+    fasteners
+    future
+    intelhex
+    junit-xml
+    lockfile
+    prettytable
+    pyserial
+    requests
+    six
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = https://github.com/ARMmbed/mbed-os-tools;
+    description = "List processing tools and functional utilities";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ rvolosatovs ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f8942bd7a86f..e12bfc555c95 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4082,6 +4082,8 @@ in {
 
   MechanicalSoup = callPackage ../development/python-modules/MechanicalSoup { };
 
+  mbed-os-tools = callPackage ../development/python-modules/mbed-os-tools { };
+
   meld3 = callPackage ../development/python-modules/meld3 { };
 
   meliae = callPackage ../development/python-modules/meliae {};
