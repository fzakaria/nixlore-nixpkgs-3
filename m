From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] offlineimap: 6.7.0.2 -> 7.0.0
Date: Sat, 23 Jul 2016 17:00:08 +0000
Message-ID: <17211.patch.0f6b69b46ec4@nixpkgs.nixlore.dev>
In-Reply-To: <17211@nixpkgs.nixlore.dev>
References: <17211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17211/commits/0f6b69b46ec432b0be492f98893d4b82e686093e
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/offlineimap/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/offlineimap/default.nix b/pkgs/tools/networking/offlineimap/default.nix
index 8e4c21875599..548fc597e292 100644
--- a/pkgs/tools/networking/offlineimap/default.nix
+++ b/pkgs/tools/networking/offlineimap/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, fetchFromGitHub, buildPythonApplication, sqlite3 }:
+{ stdenv, fetchFromGitHub, pythonPackages, sqlite3 }:
 
-buildPythonApplication rec {
-  version = "6.7.0.2";
+pythonPackages.buildPythonApplication rec {
+  version = "7.0.0";
   name = "offlineimap-${version}";
   namePrefix = "";
 
@@ -9,14 +9,12 @@ buildPythonApplication rec {
     owner = "OfflineIMAP";
     repo = "offlineimap";
     rev = "v${version}";
-    sha256 = "1zin4gz9v3w6181pjyzrmmz53h1l33hnd2qq0brspab80lm1ns3q";
+    sha256 = "15m0z3y3gxx30b980gym0mnc2icmdy2xy2ckcbmwp97ynm7pmzmp";
   };
 
   doCheck = false;
 
-  propagatedBuildInputs = [
-    sqlite3
-  ];
+  propagatedBuildInputs = [ sqlite3 pythonPackages.six ];
 
   meta = {
     description = "Synchronize emails between two repositories, so that you can read the same mailbox from multiple computers";
