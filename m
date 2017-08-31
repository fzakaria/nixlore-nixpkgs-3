From: "wisut hantanong" <wizzup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] pythonPackages.pyftgl : move to separate expression
Date: Thu, 31 Aug 2017 14:34:03 +0000
Message-ID: <28793.patch.d94d826433e5@nixpkgs.nixlore.dev>
In-Reply-To: <28793@nixpkgs.nixlore.dev>
References: <28793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28793/commits/d94d826433e53dbf892217313e6084cf9ea3405f
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyftgl/default.nix         | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 +--
 2 files changed, 21 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyftgl/default.nix

diff --git a/pkgs/development/python-modules/pyftgl/default.nix b/pkgs/development/python-modules/pyftgl/default.nix
new file mode 100644
index 000000000000..51de5e8fad5c
--- /dev/null
+++ b/pkgs/development/python-modules/pyftgl/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildPythonPackage, fetchFromGitHub
+, boost, freetype, ftgl, mesa }:
+
+buildPythonPackage rec {
+  name = "pyftgl-0.4b";
+
+  src = fetchFromGitHub {
+    owner = "umlaeute";
+    repo = "pyftgl";
+    rev = "0.4b";
+    sha256 = "12zcjv4cwwjihiaf74kslrdmmk4bs47h7006gyqfwdfchfjdgg4r";
+  };
+
+  buildInputs = [ boost freetype ftgl mesa ];
+
+  meta = with stdenv.lib; {
+    description = "Python bindings for FTGL (FreeType for OpenGL)";
+    license = licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76ddbbd349a5..6c940f56f2af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17784,8 +17784,7 @@ in {
 
   pyflakes = callPackage ../development/python-modules/pyflakes { };
 
-  pyftgl = buildPythonPackage rec {
-    name = "pyftgl-0.4b";
+  pyftgl = callPackage ../development/python-modules/pyftgl { };
 
     src = pkgs.fetchFromGitHub {
       owner = "umlaeute";
