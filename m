From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.sunpy: 1.0.2 -> 1.0.3
Date: Mon, 07 Oct 2019 23:43:30 +0000
Message-ID: <70684.patch.0d00bbec98c9@nixpkgs.nixlore.dev>
In-Reply-To: <70684@nixpkgs.nixlore.dev>
References: <70684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70684/commits/0d00bbec98c9d088321faa7f5aaba08a06682e00
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sunpy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
index 252eafec465f..3de24f1a4eba 100644
--- a/pkgs/development/python-modules/sunpy/default.nix
+++ b/pkgs/development/python-modules/sunpy/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "sunpy";
-  version = "1.0.2";
+  version = "1.0.3";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "sunpy";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0dmfzxxsjjax9wf2ljyl4z07pxbshrj828zi5qnsa9rgk4148q9x";
+    sha256 = "0z5j9b7sa4cw3hikhg9ng0w6z8vr3xshpq5s9f36wdg8lx6zaha0";
   };
 
   propagatedBuildInputs = [
@@ -68,7 +68,7 @@ buildPythonPackage rec {
   '';
 
   checkPhase = ''
-    pytest sunpy -k "not test_rotation"
+    pytest sunpy -k "not test_rotation and not README"
   '';
 
   meta = with lib; {
