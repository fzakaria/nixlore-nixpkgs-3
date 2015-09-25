From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] correct hash and add dependency
Date: Fri, 25 Sep 2015 09:37:17 +0000
Message-ID: <10052.patch.810233525c19@nixpkgs.nixlore.dev>
In-Reply-To: <10052@nixpkgs.nixlore.dev>
References: <10052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10052/commits/810233525c19bdca48867e26fec0140f4633346e
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/morphis/default.nix | 5 +++--
 pkgs/top-level/all-packages.nix                  | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/morphis/default.nix b/pkgs/applications/networking/morphis/default.nix
index 282be31bfbd0..88f01cfa6eaa 100644
--- a/pkgs/applications/networking/morphis/default.nix
+++ b/pkgs/applications/networking/morphis/default.nix
@@ -7,14 +7,15 @@ pythonPackages.buildPythonPackage rec {
 
   src = fetchurl {
     url = "https://morph.is/v${version}/morphis-${version}.tar.xz";
-    sha256 = "1wpxh5fhj8nx4yx4cvmc087cnf4iqwxf7zd7rdh2ln3pgxrjfral";
+    sha256 = "0a6diff0lipd2lds4ix7syvdag134alfidw7g4infg9l6fx54dl9";
   };
 
   buildInputs = [ pythonPackages.pbr ];
 
   propagatedBuildInputs = with pythonPackages; [
       pycrypto
-      sqlalchemy
+      sqlalchemy9
+      cython
     ];
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48ca58918fda..3528be5d4073 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2395,7 +2395,7 @@ let
   };
 
   morphis = callPackage ../applications/networking/morphis {
-    pythonPackages = python34Packages;
+    pythonPackages = python35Packages;
   };
 
   nsjail = callPackage ../tools/security/nsjail {};
