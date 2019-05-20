From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pythonPackages.msrplib: 0.19.2 -> 0.20.0
Date: Mon, 20 May 2019 17:00:34 +0000
Message-ID: <61756.patch.7e6a08e0656e@nixpkgs.nixlore.dev>
In-Reply-To: <61756@nixpkgs.nixlore.dev>
References: <61756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61756/commits/7e6a08e0656eb87eefde47c8c204cb8508c6406e
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msrplib/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/msrplib/default.nix b/pkgs/development/python-modules/msrplib/default.nix
index bba72ea62bb9..9777a6bad92d 100644
--- a/pkgs/development/python-modules/msrplib/default.nix
+++ b/pkgs/development/python-modules/msrplib/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , buildPythonPackage
-, fetchdarcs
+, fetchFromGitHub
 , eventlib
 , application
 , gnutls
@@ -8,12 +8,13 @@
 
 buildPythonPackage rec {
   pname = "python-msrplib";
-  version = "0.19.2";
+  version = "0.20.0";
 
-  src = fetchdarcs {
-    url = "http://devel.ag-projects.com/repositories/${pname}";
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = pname;
     rev = "release-${version}";
-    sha256 = "0d0krwv4hhspjgppnvh0iz51bvdbz23cjasgrppip7x8b00514gz";
+    hash = "sha256-/etzjVmafexXn4Xp6+o/xNmxRESmI5zAecXF7YSL4r4=";
   };
 
   propagatedBuildInputs = [ eventlib application gnutls ];
