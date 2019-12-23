From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] adb-shell: init at 0.1.0
Date: Mon, 23 Dec 2019 13:26:39 +0000
Message-ID: <76260.patch.e51fb41e0651@nixpkgs.nixlore.dev>
In-Reply-To: <76260@nixpkgs.nixlore.dev>
References: <76260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76260/commits/e51fb41e065166e9cc79b587b146ec191ebf37ad
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adb-shell/default.nix      | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/adb-shell/default.nix

diff --git a/pkgs/development/python-modules/adb-shell/default.nix b/pkgs/development/python-modules/adb-shell/default.nix
new file mode 100644
index 000000000000..d150ad60b922
--- /dev/null
+++ b/pkgs/development/python-modules/adb-shell/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildPythonPackage, fetchFromGitHub, pytest, cryptography, pyasn1, rsa, pycryptodome, mock }:
+
+buildPythonPackage rec {
+  pname = "adb_shell";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "JeffLIrion";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0m2l8khl9cjq5vzf748ywpwkvdcvfdb4bj3s3vqcjd40sc5rpslx";
+  };
+
+  propagatedBuildInputs = [ cryptography pyasn1 rsa ];
+
+  checkInputs = [ pytest pycryptodome mock ];
+
+  checkPhase = ''
+    pytest tests/
+    '';
+
+  meta = with lib; {
+    homepage = "https://github.com/JeffLIrion/adb_shell";
+    description = "A Python implementation of ADB with shell and FileSync functionality";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ Scriptkiddi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec8df2017414..87b0b7415843 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1414,6 +1414,8 @@ in {
 
   aafigure = callPackage ../development/python-modules/aafigure { };
 
+  adb-shell = callPackage ../development/python-modules/adb-shell { };
+
   addic7ed-cli = callPackage ../development/python-modules/addic7ed-cli { };
 
   algebraic-data-types = callPackage ../development/python-modules/algebraic-data-types { };
