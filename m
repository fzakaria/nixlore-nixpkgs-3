From: "Paul Peregud" <paulperegud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] py-solc: init at 3.2.0
Date: Sat, 13 Oct 2018 16:02:15 +0000
Message-ID: <48323.patch.7a51f5e4a531@nixpkgs.nixlore.dev>
In-Reply-To: <48323@nixpkgs.nixlore.dev>
References: <48323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48323/commits/7a51f5e4a5312d855d073e84b50a20848718f57c
X-GitHub-Login: paulperegud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++++
 .../python-modules/py-solc/default.nix        | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++-
 3 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/py-solc/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e7756f0bff11..8af70b0ca396 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3190,6 +3190,11 @@
     github = "pawelpacana";
     name = "Paweł Pacana";
   };
+  paulperegud = {
+    email = "paulperegud@gmail.com";
+    github = "paulperegud";
+    name = "Paul Peregud";
+  };
   pbogdan = {
     email = "ppbogdan@gmail.com";
     github = "pbogdan";
diff --git a/pkgs/development/python-modules/py-solc/default.nix b/pkgs/development/python-modules/py-solc/default.nix
new file mode 100644
index 000000000000..2471ffa8c6d5
--- /dev/null
+++ b/pkgs/development/python-modules/py-solc/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchPypi, buildPythonPackage, isPy3k, solc, semantic-version }:
+
+buildPythonPackage rec {
+  pname = "py-solc";
+  version = "3.2.0";
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "16lcxz9yhhv0w9dj4ayr611nf9dnpnb8mbrdrx42y1v1qvd5n2c2";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py --replace "setup_requires=['setuptools-markdown']," ""
+  '';
+
+  propagatedBuildInputs = [ solc semantic-version ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Python wrapper around the solc binary";
+    license = licenses.mit;
+    maintainers = [ maintainers.paulperegud ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4c66fd52d43b..dfcd3c40aefb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -584,9 +584,11 @@ in {
 
   PyWebDAV = callPackage ../development/python-modules/pywebdav { };
 
+  pyvoro = callPackage ../development/python-modules/pyvoro { };
+
   pyxml = disabledIf isPy3k (callPackage ../development/python-modules/pyxml{ });
 
-  pyvoro = callPackage ../development/python-modules/pyvoro { };
+  py-solc = callPackage ../development/python-modules/py-solc { };
 
   relatorio = callPackage ../development/python-modules/relatorio { };
 
