From: "Andrey Komarov" <taukus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.apio: init at 0.4.0
Date: Wed, 26 Dec 2018 00:26:51 +0000
Message-ID: <52884.patch.b57ac814a152@nixpkgs.nixlore.dev>
In-Reply-To: <52884@nixpkgs.nixlore.dev>
References: <52884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52884/commits/b57ac814a15296e4ee75824cf249212f1175aced
X-GitHub-Login: andrey-komarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apio/default.nix           | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/apio/default.nix

diff --git a/pkgs/development/python-modules/apio/default.nix b/pkgs/development/python-modules/apio/default.nix
new file mode 100644
index 000000000000..7cf0e4556b14
--- /dev/null
+++ b/pkgs/development/python-modules/apio/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, buildPythonPackage, fetchPypi, fetchurl
+, click
+, colorama
+, pyjwt
+, pyserial
+, requests
+, semantic-version
+}:
+
+buildPythonPackage rec {
+  pname = "apio";
+  version = "0.4.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "25f6a13cf037d60cbf6612311de0f0553c26865d63a2ec7686af428826a90663";
+  };
+
+  patches = [
+    (fetchurl {
+      url = https://github.com/FPGAwars/apio/commit/f8dd8774de0e6f3d57d72214fa6675f0a9c6f310.patch;
+      sha256 = "0yf1shi6bb6cn1ikj1g38hf4752rqi082x0y5q66rm29yjp7jy6r";
+    })
+  ];
+
+  propagatedBuildInputs = [ requests colorama pyjwt pyserial click semantic-version ];
+
+  meta = with stdenv.lib; {
+    description = "Open source ecosystem for open FPGA boards";
+    homepage = "https://github.com/FPGAwars/apio";
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a64ce4e869c1..91d2010e01b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -182,6 +182,8 @@ in {
 
   ansicolor = callPackage ../development/python-modules/ansicolor { };
 
+  apio = callPackage ../development/python-modules/apio { };
+
   argon2_cffi = callPackage ../development/python-modules/argon2_cffi { };
 
   asana = callPackage ../development/python-modules/asana { };
