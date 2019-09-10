From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pysmt: init at 0.8.0
Date: Tue, 10 Sep 2019 15:40:53 +0000
Message-ID: <68422.patch.abf6ed4825a6@nixpkgs.nixlore.dev>
In-Reply-To: <68422@nixpkgs.nixlore.dev>
References: <68422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68422/commits/abf6ed4825a6757f02e45e24eb18a1d824f8c68d
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysmt/default.nix          | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysmt/default.nix

diff --git a/pkgs/development/python-modules/pysmt/default.nix b/pkgs/development/python-modules/pysmt/default.nix
new file mode 100644
index 000000000000..9641d5faa5ef
--- /dev/null
+++ b/pkgs/development/python-modules/pysmt/default.nix
@@ -0,0 +1,29 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, nose
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "PySMT";
+  version = "0.8.0";
+
+  propagatedBuildInputs = [ six ];
+
+  src = fetchFromGitHub {
+    owner = "pysmt";
+    repo = "pysmt";
+    rev = "v${version}";
+    sha256 = "1s06vq06x4sm84016vsq7bb74d0wkia4193wzxqzs9pmlqwpjnrf";
+  };
+
+  checkInputs = [ nose ];
+
+  meta = with lib; {
+    description = "A solver-agnostic library for SMT Formulae manipulation and solving";
+    homepage = "https://github.com/pysmt/pysmt";
+    license = licenses.asl20;
+    maintainers = [ maintainers.pamplemousse ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6bc54ebef679..a9e739604ab6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -987,6 +987,8 @@ in {
 
   pyres = callPackage ../development/python-modules/pyres { };
 
+  PySMT = callPackage ../development/python-modules/pysmt { };
+
   pyqt4 = callPackage ../development/python-modules/pyqt/4.x.nix {
     inherit (pkgs) pkgconfig;
   };
