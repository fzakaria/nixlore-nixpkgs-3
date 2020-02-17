From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.scan-build: init at 2.0.18
Date: Mon, 17 Feb 2020 21:07:00 +0000
Message-ID: <80374.patch.af8ed4ce2d6c@nixpkgs.nixlore.dev>
In-Reply-To: <80374@nixpkgs.nixlore.dev>
References: <80374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80374/commits/af8ed4ce2d6c3dfe85543baf277a8a26ada541df
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scan-build/default.nix     | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/scan-build/default.nix

diff --git a/pkgs/development/python-modules/scan-build/default.nix b/pkgs/development/python-modules/scan-build/default.nix
new file mode 100644
index 000000000000..0354a65384fd
--- /dev/null
+++ b/pkgs/development/python-modules/scan-build/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, fetchFromGitHub, isPy27, nose, clang }:
+
+buildPythonPackage rec {
+  pname = "scan-build";
+  version = "2.0.18";
+  disabled = isPy27;
+
+  src = fetchFromGitHub{
+    owner = "rizsotto";
+    repo = pname;
+    rev = version;
+    sha256 = "1fpmpg41314qwy6prwknh0hkclcqc1lm7lbmh4r8scsfzs3zch6b";
+  };
+
+  # ignore odd clang tests
+  checkInputs = [ nose clang ];
+  checkPhase = "nosetests -e test_get_clang_arguments_fails tests/unit";
+
+  meta = with lib; {
+    homepage = "https://github.com/rizsotto/scan-build";
+    license = licenses.ncsa;
+    description = "Static code analyzer wrapper for Clang";
+    maintainers = with maintainers; [ malo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28090e0075a9..ae57c017604f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3180,6 +3180,8 @@ in {
 
   pyrtlsdr = callPackage ../development/python-modules/pyrtlsdr { };
 
+  scan-build = callPackage ../development/python-modules/scan-build { };
+
   scandir = callPackage ../development/python-modules/scandir { };
 
   schema = callPackage ../development/python-modules/schema {};
