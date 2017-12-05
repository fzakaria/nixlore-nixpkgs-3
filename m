From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] devpi-client: 3.1.0rc1 -> 3.1.0
Date: Tue, 05 Dec 2017 10:34:21 +0000
Message-ID: <32335.patch.29672cf7ce7e@nixpkgs.nixlore.dev>
In-Reply-To: <32335@nixpkgs.nixlore.dev>
References: <32335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32335/commits/29672cf7ce7ec30a19960210f88daca17232d2ad
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enable tests with packaged devpi-server
---
 pkgs/development/tools/devpi-client/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/devpi-client/default.nix b/pkgs/development/tools/devpi-client/default.nix
index 9da88f6c63d8..76b35d65b216 100644
--- a/pkgs/development/tools/devpi-client/default.nix
+++ b/pkgs/development/tools/devpi-client/default.nix
@@ -1,17 +1,21 @@
-{ stdenv, pythonPackages, glibcLocales} :
+{ stdenv
+, pythonPackages
+, glibcLocales
+, devpi-server
+} :
 
 pythonPackages.buildPythonApplication rec {
   name = "${pname}-${version}";
   pname = "devpi-client";
-  version = "3.1.0rc1";
+  version = "3.1.0";
 
   src = pythonPackages.fetchPypi {
     inherit pname version;
-    sha256 = "0kfyva886k9zxmilqb2yviwqzyvs3n36if3s56y4clbvw9hr2lc3";
+    sha256 = "0w47x3lkafcg9ijlaxllmq4886nsc91w49ck1cd7vn2gafkwjkgr";
   };
-  # requires devpi-server which is currently not packaged
+
   doCheck = true;
-  checkInputs = with pythonPackages; [ pytest webtest mock ];
+  checkInputs = with pythonPackages; [ pytest webtest mock devpi-server ];
   checkPhase = "py.test";
 
   LC_ALL = "en_US.UTF-8";
