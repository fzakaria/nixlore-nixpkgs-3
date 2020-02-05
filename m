From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.python-pam: init at 1.8.4
Date: Wed, 05 Feb 2020 14:49:22 +0000
Message-ID: <79274.patch.7e80206e7690@nixpkgs.nixlore.dev>
In-Reply-To: <79274@nixpkgs.nixlore.dev>
References: <79274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79274/commits/7e80206e769084f6c733fbb82b283883ca7ed75e
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-pam/default.nix     | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-pam/default.nix

diff --git a/pkgs/development/python-modules/python-pam/default.nix b/pkgs/development/python-modules/python-pam/default.nix
new file mode 100644
index 000000000000..21cb79d3eeb8
--- /dev/null
+++ b/pkgs/development/python-modules/python-pam/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, buildPythonPackage, fetchPypi, pam }:
+
+buildPythonPackage rec {
+  pname = "python-pam";
+  version = "1.8.4";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "c856d9c89fedb33951dd8a95727ae57c6887b02d065bbdffd2fd9dbc0183909b";
+  };
+  
+  # ctypes.util.find_library does not work on Nix
+  patchPhase = ''
+    substituteInPlace pam.py --replace 'find_library("pam")' '"${pam.out}/lib/libpam${stdenv.hostPlatform.extensions.sharedLibrary}"'
+  '';
+  
+  # there is no test code for this module
+  doCheck = false;
+  
+  meta = with lib; {
+    description = "Python PAM module using ctypes";
+    homepage = "https://github.com/FirefighterBlu3/python-pam";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..236bfd82fb0a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1272,6 +1272,8 @@ in {
 
   python-packer = callPackage ../development/python-modules/python-packer { };
 
+  python-pam = callPackage ../development/python-modules/python-pam { };
+
   python-periphery = callPackage ../development/python-modules/python-periphery { };
 
   python-prctl = callPackage ../development/python-modules/python-prctl { };
