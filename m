From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appdaemon: 3.0.0b4 -> 3.0.0
Date: Sun, 18 Mar 2018 16:38:24 +0000
Message-ID: <37331.patch.9d98f0cbe801@nixpkgs.nixlore.dev>
In-Reply-To: <37331@nixpkgs.nixlore.dev>
References: <37331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37331/commits/9d98f0cbe80111c283ed87a7d470ef4184c268ca
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/appdaemon.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/home-assistant/appdaemon.nix b/pkgs/servers/home-assistant/appdaemon.nix
index db6380bcf128..a6119e58d7cf 100644
--- a/pkgs/servers/home-assistant/appdaemon.nix
+++ b/pkgs/servers/home-assistant/appdaemon.nix
@@ -33,16 +33,11 @@ let
 
 in python.pkgs.buildPythonApplication rec {
   pname = "appdaemon";
-  version = "3.0.0b4";
+  version = "3.0.0";
 
   src = python.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "0dfc37ecd8e1344001d4970d32813c581aba1385cf3b82c69f8b7df2eca6c019";
-  };
-
-  patches = fetchpatch {
-    url = "${meta.homepage}/pull/252.patch";
-    sha256 = "164qvgdibd2645yxm4n16bhnan13wrchfi70jp2ff806fwdg9mg0";
+    sha256 = "ed925d3cb25db2c3f57304a0bca8fd0d9072d7ffe347ac5fcf68c4a30b7f1721";
   };
 
   propagatedBuildInputs = with python.pkgs; [
