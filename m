From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.autograd-gamma: init at 0.4.1
Date: Wed, 05 Feb 2020 14:39:23 +0000
Message-ID: <79267.patch.4c261dbf38f7@nixpkgs.nixlore.dev>
In-Reply-To: <79267@nixpkgs.nixlore.dev>
References: <79267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79267/commits/4c261dbf38f70c840942dfdf5b947a9061c849ae
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/autograd-gamma/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100755 pkgs/development/python-modules/autograd-gamma/default.nix

diff --git a/pkgs/development/python-modules/autograd-gamma/default.nix b/pkgs/development/python-modules/autograd-gamma/default.nix
new file mode 100755
index 000000000000..2042acb8a24f
--- /dev/null
+++ b/pkgs/development/python-modules/autograd-gamma/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildPythonPackage, fetchFromGitHub, autograd, pytest, scipy }:
+
+buildPythonPackage rec {
+  pname = "autograd-gamma";
+  version = "0.4.1";
+  
+  src = fetchFromGitHub {
+    owner = "CamDavidsonPilon";
+    repo = pname;
+    rev = "v" + version;
+    sha256 = "07fbc3nndr3qc3svja393ip4zcm3v7z94gv10w8ni5sjkj1fw24k";
+  };
+  
+  propagatedBuildInputs = [ autograd scipy ];
+  
+  checkInputs = [ pytest ];
+  
+  checkPhase = ''
+    pytest tests
+  '';
+  
+  meta = with lib; {
+    description = "Autograd compatible approximations to the gamma family of functions";
+    homepage = "https://github.com/CamDavidsonPilon/autograd-gamma";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 148990650dd2..7e5115dfd66f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -232,6 +232,8 @@ in {
 
   autograd = callPackage ../development/python-modules/autograd { };
 
+  autograd-gamma = callPackage ../development/python-modules/autograd-gamma { };
+
   autologging = callPackage ../development/python-modules/autologging { };
 
   automat = callPackage ../development/python-modules/automat { };
