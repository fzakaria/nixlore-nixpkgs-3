From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] androidtv: init at 0.0.37
Date: Mon, 23 Dec 2019 13:26:41 +0000
Message-ID: <76260.patch.084bfa52f9c3@nixpkgs.nixlore.dev>
In-Reply-To: <76260@nixpkgs.nixlore.dev>
References: <76260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76260/commits/084bfa52f9c35119511338489e606404f096d102
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/androidtv/default.nix      | 28 +++++++++++++++++++
 .../python-modules/firetv/default.nix         |  2 +-
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/androidtv/default.nix

diff --git a/pkgs/development/python-modules/androidtv/default.nix b/pkgs/development/python-modules/androidtv/default.nix
new file mode 100644
index 000000000000..e73a2beb5aba
--- /dev/null
+++ b/pkgs/development/python-modules/androidtv/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildPythonPackage, fetchFromGitHub, pytest, adb-shell, pure-python-adb }:
+
+buildPythonPackage rec {
+  pname = "androidtv";
+  version = "0.0.37";
+
+  src = fetchFromGitHub {
+    owner = "JeffLIrion";
+    repo = "python-${pname}";
+    rev = "v${version}";
+    sha256 = "0kxwn1p35wsqppc3lynd854nb31ffwb0khsc15c67jnk11l1fj0c";
+  };
+
+  propagatedBuildInputs = [ adb-shell pure-python-adb ];
+
+  checkInputs = [ pytest ];
+
+  checkPhase = ''
+    pytest tests/
+    '';
+
+  meta = with lib; {
+    homepage = "https://github.com/JeffLIrion/androidtv";
+    description = "androidtv is a Python 3 package that provides state information and control of Android TV and Fire TV devices via ADB";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Scriptkiddi ];
+  };
+}
diff --git a/pkgs/development/python-modules/firetv/default.nix b/pkgs/development/python-modules/firetv/default.nix
index 21e44bb45815..6e157d5c3697 100644
--- a/pkgs/development/python-modules/firetv/default.nix
+++ b/pkgs/development/python-modules/firetv/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , adb-homeassistant
 , flask
-, pure-python-adb-homeassistant
+, pure-python-adb
 , pycryptodome
 , pyyaml
 , rsa
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 828bd4c9fa43..877f91b350f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1424,6 +1424,8 @@ in {
 
   altair = callPackage ../development/python-modules/altair { };
 
+  androidtv = callPackage ../development/python-modules/androidtv { };
+
   vega = callPackage ../development/python-modules/vega { };
 
   accupy = callPackage ../development/python-modules/accupy { };
