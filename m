From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python.pkgs.yowsup: fix tests
Date: Sat, 14 Oct 2017 09:25:17 +0000
Message-ID: <30406.patch.2d53205c9357@nixpkgs.nixlore.dev>
In-Reply-To: <30406@nixpkgs.nixlore.dev>
References: <30406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30406/commits/2d53205c935784a0c331210afefe0f93a5cfaf16
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yowsup/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/yowsup/default.nix b/pkgs/development/python-modules/yowsup/default.nix
index 0b068d16330b..fce974ccd3ac 100644
--- a/pkgs/development/python-modules/yowsup/default.nix
+++ b/pkgs/development/python-modules/yowsup/default.nix
@@ -1,17 +1,22 @@
-{ buildPythonPackage, stdenv, fetchFromGitHub, six, python-axolotl }:
+{ buildPythonPackage, stdenv, fetchFromGitHub, six, python-axolotl, pytest }:
 
 buildPythonPackage rec {
   name = "${pname}-${version}";
   pname = "yowsup";
-  version = "v2.5.2";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "tgalal";
     repo = "yowsup";
-    rev = version;
+    rev = "v${version}";
     sha256 = "16l8jmr32wwvl11m0a4r4id3dkfqj2n7dn6gky1077xwmj2da4fl";
   };
 
+  checkInputs = [ pytest ];
+  checkPhase = ''
+    HOME=$(mktemp -d) py.test yowsup
+  '';
+
   patches = [ ./argparse-dependency.patch ];
 
   propagatedBuildInputs = [ six python-axolotl ];
