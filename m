From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pythonPackages.milksnake: init at 0.1.1
Date: Mon, 25 Dec 2017 14:22:59 +0000
Message-ID: <33052.patch.1ae2ce421d24@nixpkgs.nixlore.dev>
In-Reply-To: <33052@nixpkgs.nixlore.dev>
References: <33052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33052/commits/1ae2ce421d24524b182875ac78c9e9bc35abdb6c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/milksnake/default.nix      | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/milksnake/default.nix

diff --git a/pkgs/development/python-modules/milksnake/default.nix b/pkgs/development/python-modules/milksnake/default.nix
new file mode 100644
index 000000000000..e210f256c083
--- /dev/null
+++ b/pkgs/development/python-modules/milksnake/default.nix
@@ -0,0 +1,22 @@
+{ lib, python3Packages, buildPythonPackage, fetchurl }:
+
+buildPythonPackage rec {
+  pname = "milksnake";
+  version = "0.1.1";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://pypi.python.org/packages/04/12/358c2c7a27f06a71d69e44a4b7f62411524c25e6c7284b5a0f757a9ba068/milksnake-0.1.1.zip";
+    sha256 = "12bdyc2kjqpiq8wrbsk7ymcq2xdakri3bsvaqgsyzj33wyzbcwzy";
+  };
+
+  buildInputs = with python3Packages; [
+   cffi
+  ];
+
+  meta = with lib; {
+    description = "A python library that extends setuptools for binary extensions.";
+    homepage = https://pypi.python.org/pypi/milksnake/;
+    license = licenses.apl;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f0bbdd9dc73..2f36a5e5852b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10712,6 +10712,8 @@ in {
     };
   };
 
+  milksnake = callPackage ../development/python-modules/milksnake { };
+
   minimock = buildPythonPackage rec {
     version = "1.2.8";
     name = "minimock-${version}";
