From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python-gflags: 2.0 -> 3.1.1
Date: Sun, 25 Jun 2017 20:24:21 +0000
Message-ID: <26858.patch.1b1c5dfdf6eb@nixpkgs.nixlore.dev>
In-Reply-To: <26858@nixpkgs.nixlore.dev>
References: <26858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26858/commits/1b1c5dfdf6eb66703b865074bf4f3d7e464128a5
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 906f9b6b3919..51661319478a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11607,15 +11607,17 @@ in {
 
 
   gflags = buildPythonPackage rec {
-    name = "gflags-2.0";
+    version = "3.1.1";
+    name = "gflags-${version}";
 
-    src = pkgs.fetchurl {
-      url = "http://python-gflags.googlecode.com/files/python-${name}.tar.gz";
-      sha256 = "1mkc7315bpmh39vbn0jq237jpw34zsrjr1sck98xi36bg8hnc41i";
+    src = fetchPypi {
+      inherit version;
+      pname = "python-gflags";
+      sha256 = "0qvcizlz6r4511kl4jlg6fr34y1ka956dr2jj1q0qcklr94n9zxa";
     };
 
     meta = {
-      homepage = http://code.google.com/p/python-gflags/;
+      homepage = https://github.com/google/python-gflags;
       description = "A module for command line handling, similar to Google's gflags for C++";
     };
   };
