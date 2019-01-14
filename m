From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.mbed-ls: init at 1.6.2
Date: Mon, 14 Jan 2019 16:02:42 +0000
Message-ID: <53956.patch.bd3f74b3e6d3@nixpkgs.nixlore.dev>
In-Reply-To: <53956@nixpkgs.nixlore.dev>
References: <53956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53956/commits/bd3f74b3e6d35e15c93315646b081090b05f0724
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mbed-ls/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/mbed-ls/default.nix

diff --git a/pkgs/development/python-modules/mbed-ls/default.nix b/pkgs/development/python-modules/mbed-ls/default.nix
new file mode 100644
index 000000000000..cf520f047916
--- /dev/null
+++ b/pkgs/development/python-modules/mbed-ls/default.nix
@@ -0,0 +1,36 @@
+{ lib, buildPythonPackage, fetchPypi, appdirs, fasteners, prettytable, pytest, mock }:
+
+buildPythonPackage rec {
+  pname = "mbed-ls";
+  version = "1.6.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0nyb3cw4851cs8201q2fkna0z565j7169vj7wm2c88c8fm6qd21i";
+  };
+
+  checkInputs = [
+    mock
+    pytest
+  ];
+
+  propagatedBuildInputs = [
+    appdirs
+    fasteners
+    prettytable
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+
+    # this test requires test_data, which is not present in Pypi
+    rm test/platform_detection.py
+  '';
+
+  meta = with lib; {
+    description = "A Python module that detects and lists mbed-enabled devices connected to the host computer";
+    homepage = https://github.com/ARMmbed/mbed-os-tools;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ rvolosatovs ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3c687b820a5..d500b7203d86 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3727,6 +3727,8 @@ in {
 
   maya = callPackage ../development/python-modules/maya { };
 
+  mbed-ls = callPackage ../development/python-modules/mbed-ls { };
+
   mccabe = callPackage ../development/python-modules/mccabe { };
 
   mechanize = callPackage ../development/python-modules/mechanize { };
