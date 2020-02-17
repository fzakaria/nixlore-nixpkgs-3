From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.mirakuru: init at 2.1.2
Date: Mon, 17 Feb 2020 09:07:33 +0000
Message-ID: <80344.patch.702869d5dd92@nixpkgs.nixlore.dev>
In-Reply-To: <80344@nixpkgs.nixlore.dev>
References: <80344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80344/commits/702869d5dd92c3634d39166f76dde6654c985a5c
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mirakuru/default.nix       | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/mirakuru/default.nix

diff --git a/pkgs/development/python-modules/mirakuru/default.nix b/pkgs/development/python-modules/mirakuru/default.nix
new file mode 100644
index 000000000000..e9ba41bf5591
--- /dev/null
+++ b/pkgs/development/python-modules/mirakuru/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildPythonPackage, fetchFromGitHub, netcat, ps, psutil, pytest, pytestcov, python-daemon }:
+
+buildPythonPackage rec {
+  pname = "mirakuru";
+  version = "2.1.2";
+  
+  src = fetchFromGitHub {
+    owner = "ClearcodeHQ";
+    repo = pname;
+    rev = "v" + version;
+    sha256 = "0nhf3i1yav3nwddcv4pdrj8f7mm5hzfi2ps1d7vrimxr9knkny2c";
+  };
+  
+  propagatedBuildInputs = [ psutil ];
+  
+  checkInputs = [ netcat ps pytest pytestcov python-daemon ];
+  
+  checkPhase = ''
+    pytest tests
+  '';
+  
+  meta = with lib; {
+    description = "Process orchestration tool designed for functional and integration tests";
+    homepage = "https://github.com/ClearcodeHQ/mirakuru";
+    license = licenses.lgpl3;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 148990650dd2..2f61a32f4f2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -847,6 +847,8 @@ in {
 
   mininet-python = (toPythonModule (pkgs.mininet.override{ inherit python; })).py;
 
+  mirakuru = callPackage ../development/python-modules/mirakuru { };
+
   mkl-service = callPackage ../development/python-modules/mkl-service { };
 
   mnist = callPackage ../development/python-modules/mnist { };
