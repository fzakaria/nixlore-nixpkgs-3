From: "Robert W. Brewer" <rwb123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyznap: 1.2.1 -> 1.4.3
Date: Sun, 13 Oct 2019 23:20:07 +0000
Message-ID: <71097.patch.8a2a2d3a9615@nixpkgs.nixlore.dev>
In-Reply-To: <71097@nixpkgs.nixlore.dev>
References: <71097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71097/commits/8a2a2d3a9615245368ff8265ab65f505ee9d11fd
X-GitHub-Login: rbrewer123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/pyznap/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/pyznap/default.nix b/pkgs/tools/backup/pyznap/default.nix
index eb714b64a973..42df651e1a8f 100644
--- a/pkgs/tools/backup/pyznap/default.nix
+++ b/pkgs/tools/backup/pyznap/default.nix
@@ -1,17 +1,22 @@
 { lib
 , buildPythonApplication
 , fetchPypi
+, setuptools
 }:
 
 buildPythonApplication rec {
   pname = "pyznap";
-  version = "1.2.1";
+  version = "1.4.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0pnngr4zdxkf6b570ikzvkrm3a8fr47w6crjaw7ln094qkniywvj";
+    sha256 = "00xpw6rmkq5cfjfw23mv0917wfzvb5zxj420p6yh0rnl3swh7gi8";
   };
 
+  propagatedBuildInputs = [
+    setuptools
+  ];  
+
   # tests aren't included in the PyPI packages
   doCheck = false;
 
