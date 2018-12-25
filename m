From: "Andrey Komarov" <taukus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.tinyprog: init at 1.0.21
Date: Tue, 25 Dec 2018 23:29:57 +0000
Message-ID: <52878.patch.c9191fe5a6fe@nixpkgs.nixlore.dev>
In-Reply-To: <52878@nixpkgs.nixlore.dev>
References: <52878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52878/commits/c9191fe5a6fe834af5fa23832d4fccb4872094b3
X-GitHub-Login: andrey-komarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tinyprog/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/tinyprog/default.nix

diff --git a/pkgs/development/python-modules/tinyprog/default.nix b/pkgs/development/python-modules/tinyprog/default.nix
new file mode 100644
index 000000000000..6cf3c0f2fff6
--- /dev/null
+++ b/pkgs/development/python-modules/tinyprog/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, buildPythonPackage, fetchPypi, isPy3k
+, intelhex
+, jsonmerge
+, packaging  
+, pyserial
+, pyusb
+, six
+, tqdm
+}:
+
+buildPythonPackage rec {
+  pname = "tinyprog";
+  version = "1.0.21";
+  format = "wheel";
+
+  src = fetchPypi ({
+    inherit pname version format;
+  } // (if isPy3k then {
+    python = "py3";
+    sha256 = "f347e97a0f2cd67b6cc0331f6b64b284c45e644e12cd4183fa84919c1ea0e151";
+  } else {
+    python = "py2";
+    sha256 = "1987dffe4d17e9bdb03db17e70a0a0e713b2b8c3a523b57ecc8b1bd5e9091a68";  
+  }));
+
+  propagatedBuildInputs = [ pyusb tqdm six jsonmerge pyserial intelhex packaging ];
+
+  meta = with stdenv.lib; {
+    description = "Programmer for FPGA boards using the TinyFPGA USB Bootloader";
+    homepage = "https://github.com/tinyfpga/TinyFPGA-Bootloader/";
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78142a573d87..cc6e637256f2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4010,6 +4010,8 @@ in {
 
   texttable = callPackage ../development/python-modules/texttable { };
 
+  tinyprog = callPackage ../development/python-modules/tinyprog {};
+
   tiros = callPackage ../development/python-modules/tiros { };
 
   tifffile = callPackage ../development/python-modules/tifffile { };
