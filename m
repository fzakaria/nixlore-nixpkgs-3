From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/29] pythonPackages.pytest-mpl: refactor fix broken python 2 test
Date: Sun, 14 Jul 2019 22:37:21 +0000
Message-ID: <64751.patch.f9a942c65297@nixpkgs.nixlore.dev>
In-Reply-To: <64751@nixpkgs.nixlore.dev>
References: <64751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64751/commits/f9a942c65297c5ecd1baa5b73b8c8272f95fa684
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-mpl/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-mpl/default.nix b/pkgs/development/python-modules/pytest-mpl/default.nix
index c3bd4c59f049..0baaa9c5dfca 100644
--- a/pkgs/development/python-modules/pytest-mpl/default.nix
+++ b/pkgs/development/python-modules/pytest-mpl/default.nix
@@ -25,11 +25,15 @@ buildPythonPackage rec {
   ];
 
   checkPhase = ''
+    export HOME=$(mktemp -d)
+    mkdir -p $HOME/.config/matplotlib
+    echo "backend: ps" > $HOME/.config/matplotlib/matplotlibrc
+
     pytest
   '';
 
   meta = with lib; {
-    description = "pytest plugin to help with testing figures output from Matplotlib";
+    description = "Pytest plugin to help with testing figures output from Matplotlib";
     homepage = https://github.com/matplotlib/pytest-mpl;
     license = licenses.bsd3;
     maintainers = [ maintainers.costrouc ];
