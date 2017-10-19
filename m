From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.python-fontconfig: do test
Date: Thu, 19 Oct 2017 10:34:13 +0000
Message-ID: <30576.patch.0f27c7853ba8@nixpkgs.nixlore.dev>
In-Reply-To: <30576@nixpkgs.nixlore.dev>
References: <30576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30576/commits/0f27c7853ba8665abb7938ed957867232f1aa57c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-fontconfig/default.nix            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-fontconfig/default.nix b/pkgs/development/python-modules/python-fontconfig/default.nix
index 4097f2750f84..42192220f89a 100644
--- a/pkgs/development/python-modules/python-fontconfig/default.nix
+++ b/pkgs/development/python-modules/python-fontconfig/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, fontconfig }:
+{ lib, buildPythonPackage, fetchPypi, fontconfig, python, freefont_ttf }:
 
 buildPythonPackage rec {
   pname = "Python-fontconfig";
@@ -12,6 +12,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ fontconfig ];
 
+  buildInputs = [ freefont_ttf ];
+
+  checkPhase = "echo y | ${python.interpreter} test/test.py";
+
   meta = {
     homepage = https://github.com/Vayn/python-fontconfig;
     description = "Python binding for Fontconfig";
