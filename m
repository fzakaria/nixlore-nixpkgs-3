From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.radon: init at 3.0.3
Date: Sat, 06 Jul 2019 18:33:07 +0000
Message-ID: <64393.patch.45d5dd1fd3f2@nixpkgs.nixlore.dev>
In-Reply-To: <64393@nixpkgs.nixlore.dev>
References: <64393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64393/commits/45d5dd1fd3f24729bd5990468142988f0a29d250
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/radon/default.nix          | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/radon/default.nix

diff --git a/pkgs/development/python-modules/radon/default.nix b/pkgs/development/python-modules/radon/default.nix
new file mode 100644
index 000000000000..e5a63da540c8
--- /dev/null
+++ b/pkgs/development/python-modules/radon/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, fetchPypi, flake8-polyfill, colorama, mando, future }:
+
+buildPythonPackage rec {
+  pname = "radon";
+  version = "3.0.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0g9bi0qchjd6illda65k59ipf00s2hxvc9bl0sdsirxsx263087f";
+  };
+
+  propagatedBuildInputs = [ flake8-polyfill colorama mando future ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Code Metrics in Python";
+    homepage = https://radon.readthedocs.org/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ lnl7 ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 237131ad464b..02431f96fad3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4296,6 +4296,8 @@ in {
 
   qutip = callPackage ../development/python-modules/qutip { };
 
+  radon = callPackage ../development/python-modules/radon { };
+
   rcssmin = callPackage ../development/python-modules/rcssmin { };
 
   recommonmark = callPackage ../development/python-modules/recommonmark { };
