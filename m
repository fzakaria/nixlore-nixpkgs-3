From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Revert "require python>=3.5 for pymc3"
Date: Sat, 28 Apr 2018 19:12:50 +0000
Message-ID: <39660.patch.7ca9811369d3@nixpkgs.nixlore.dev>
In-Reply-To: <39660@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660/commits/7ca9811369d38652071dbf303e2ac8d4f8cf6a00
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7a8fd0358b6af03f5bb93d98e894646886fb87be.
---
 pkgs/top-level/python-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a5edfe40b4ec..4ec2045313ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10135,9 +10135,7 @@ in {
 
   pygraphviz = callPackage ../development/python-modules/pygraphviz { };
 
-  pymc3 = if pythonAtLeast "3.5"
-    then callPackage ../development/python-modules/pymc3 { }
-    else null;
+  pymc3 = callPackage ../development/python-modules/pymc3 { };
 
   pympler = buildPythonPackage rec {
     pname = "Pympler";
