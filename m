From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] Updating internetarchive from 0.8.3 to 0.9.3
Date: Fri, 18 Dec 2015 08:21:05 +0000
Message-ID: <11804.patch.159cae96e2e6@nixpkgs.nixlore.dev>
In-Reply-To: <11804@nixpkgs.nixlore.dev>
References: <11804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11804/commits/159cae96e2e6b32f6dac19be3a45661d4ed316f7
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to update pyyaml for it to work.
---
 pkgs/top-level/python-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ba96db89335..0d3fec8e1160 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3855,12 +3855,12 @@ let
     };
   };
 
-  internetarchive = let ver = "0.8.3"; in buildPythonPackage rec {
+  internetarchive = let ver = "0.9.3"; in buildPythonPackage rec {
     name = "internetarchive-${ver}";
 
     src = pkgs.fetchurl {
       url = "https://github.com/jjjake/internetarchive/archive/v${ver}.tar.gz";
-      sha256 = "0j3l13zvbx50j66l6pnf8y8y8m6gk1sc3yssvfd2scvmv4gnmm8n";
+      sha256 = "0camj5id9i2nw3zarykz1iaz4wsxv5s5774m0all70nq0f1z49wd";
     };
 
     # It is hardcoded to specific versions, I don't know why.
@@ -11674,11 +11674,11 @@ let
 
 
   pyyaml = buildPythonPackage (rec {
-    name = "PyYAML-3.10";
+    name = "PyYAML-3.11";
 
     src = pkgs.fetchurl {
       url = "http://pyyaml.org/download/pyyaml/${name}.zip";
-      sha256 = "1r127fa354ppb667f4acxlzwxixap1jgzjrr790bw8mcpxv2hqaa";
+      sha256 = "1jbagwfs5is9fb7c5sfxhrri6yn1sp3kfbd6hkd8v1zga31kmfqr";
     };
 
     buildInputs = with self; [ pkgs.pyrex ];
