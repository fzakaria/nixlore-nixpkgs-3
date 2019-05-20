From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] pythonPackages.xcaplib: 1.2.1 -> 1.2.2
Date: Mon, 20 May 2019 17:00:35 +0000
Message-ID: <61756.patch.fa49fd7b9f21@nixpkgs.nixlore.dev>
In-Reply-To: <61756@nixpkgs.nixlore.dev>
References: <61756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61756/commits/fa49fd7b9f21a4ac5d7e644e494e664e964a0b4e
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xcaplib/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/xcaplib/default.nix b/pkgs/development/python-modules/xcaplib/default.nix
index 7002c43cf2bc..d72cd3663ff6 100644
--- a/pkgs/development/python-modules/xcaplib/default.nix
+++ b/pkgs/development/python-modules/xcaplib/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , buildPythonPackage
-, fetchdarcs
+, fetchFromGitHub
 , isPy3k
 , eventlib
 , application
@@ -8,13 +8,14 @@
 
 buildPythonPackage rec {
   pname = "python-xcaplib";
-  version = "1.2.1";
+  version = "1.2.2";
   disabled = isPy3k;
 
-  src = fetchdarcs {
-    url = "http://devel.ag-projects.com/repositories/${pname}";
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = pname;
     rev = "release-${version}";
-    sha256 = "15ww8f0a9zh37mypw5s4q1qk44cwf7jlhc9q1z4vjlpvnzimg54v";
+    hash = "sha256-K05xcZ7SVStgDeboxhFQILNpegrO7ke2jrti+Nxe+QY=";
   };
 
   propagatedBuildInputs = [ eventlib application ];
