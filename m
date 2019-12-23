From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pure-python-adb: init at 0.2.3-dev
Date: Mon, 23 Dec 2019 13:26:40 +0000
Message-ID: <76260.patch.7f01ec6a7967@nixpkgs.nixlore.dev>
In-Reply-To: <76260@nixpkgs.nixlore.dev>
References: <76260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76260/commits/7f01ec6a7967602cd17331e2237a55d26abeac88
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pure-python-adb-homeassistant/default.nix | 24 ---------------
 .../pure-python-adb/default.nix               | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++-
 3 files changed, 32 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pure-python-adb-homeassistant/default.nix
 create mode 100644 pkgs/development/python-modules/pure-python-adb/default.nix

diff --git a/pkgs/development/python-modules/pure-python-adb-homeassistant/default.nix b/pkgs/development/python-modules/pure-python-adb-homeassistant/default.nix
deleted file mode 100644
index 51db97835553..000000000000
--- a/pkgs/development/python-modules/pure-python-adb-homeassistant/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-}:
-buildPythonPackage rec {
-  pname = "pure-python-adb-homeassistant";
-  version = "0.1.6.dev0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "fe6d90220a6880649f6d6df4e707ce5034676710ee6146145ef995f7b769a482";
-  };
-
-  # Disable tests as they require docker, docker-compose and a dedicated
-  # android emulator
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Pure python implementation of the adb client";
-    homepage = https://github.com/JeffLIrion/pure-python-adb;
-    license = licenses.mit;
-    maintainers = [ maintainers.makefu ];
-  };
-}
diff --git a/pkgs/development/python-modules/pure-python-adb/default.nix b/pkgs/development/python-modules/pure-python-adb/default.nix
new file mode 100644
index 000000000000..ceb5926a3e46
--- /dev/null
+++ b/pkgs/development/python-modules/pure-python-adb/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildPythonPackage, fetchFromGitHub, pytest}:
+
+buildPythonPackage rec {
+  pname = "pure-python-adb";
+  version = "0.2.3-dev";
+
+  src = fetchFromGitHub {
+    owner = "Swind";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1xxn62q1qjywmvvnshilzmj139c2rrsa7sp2a4h3w2z0k6kjakhs";
+  };
+
+  propagatedBuildInputs = [ ];
+
+  checkInputs = [ pytest ];
+
+  # Other tests require networking
+  checkPhase = ''
+    pytest test/test_logging.py
+    '';
+
+  meta = with lib; {
+    homepage = "https://github.com/Swind/pure-python-adb";
+    description = "This is pure-python implementation of the ADB client";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Scriptkiddi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87b0b7415843..828bd4c9fa43 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -935,7 +935,9 @@ in {
 
   proglog = callPackage ../development/python-modules/proglog { };
 
-  pure-python-adb-homeassistant = callPackage ../development/python-modules/pure-python-adb-homeassistant { };
+  pure-python-adb = callPackage ../development/python-modules/pure-python-adb { };
+
+  pure-python-adb-homeassistant = self.pure-python-adb;
 
   purl = callPackage ../development/python-modules/purl { };
 
