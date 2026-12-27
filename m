From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sudachidict: 20260428 -> 20261015
Date: Sun, 27 Dec 2026 23:52:59 +0000
Message-ID: <608276.patch.e581e98d40a8@nixpkgs.nixlore.dev>
In-Reply-To: <608276@nixpkgs.nixlore.dev>
References: <608276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608276/commits/e581e98d40a8e67f9da46e19847ee84b3816b687
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/WorksApplications/SudachiDict/releases/tag/v20261015

This is the first release shipping dictionaries in the V1 binary format
required by sudachi-rs/sudachipy 0.7. The python packages' setup.py
still pins sudachipy<0.7, so relax it.
---
 pkgs/by-name/su/sudachidict/package.nix                 | 8 ++++----
 pkgs/development/python-modules/sudachidict/default.nix | 4 +++-
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/su/sudachidict/package.nix b/pkgs/by-name/su/sudachidict/package.nix
index 9e290b705ee1..1a70998c3bee 100644
--- a/pkgs/by-name/su/sudachidict/package.nix
+++ b/pkgs/by-name/su/sudachidict/package.nix
@@ -7,20 +7,20 @@
 
 let
   pname = "sudachidict";
-  version = "20260428";
+  version = "20261015";
 
   srcs = {
     core = fetchzip {
       url = "https://github.com/WorksApplications/SudachiDict/releases/download/v${version}/sudachi-dictionary-${version}-core.zip";
-      hash = "sha256-CTsSxUa+daLpoNDr4kIVhzAM6E1k3ZwvAhE7Lccm4YM=";
+      hash = "sha256-PEoBwPQPOuZ3HofQqlqhA6C7Y89Uq0ySMQCTqZOq5GY=";
     };
     small = fetchzip {
       url = "https://github.com/WorksApplications/SudachiDict/releases/download/v${version}/sudachi-dictionary-${version}-small.zip";
-      hash = "sha256-okLmQST77Iz/MkdcuhZ+Q+SDlgcM0bXTR4KNKqPHIlg=";
+      hash = "sha256-gX37YC8rvl/eDS+28xiXtCEzabVKuQsjh/gQFaPCJl0=";
     };
     full = fetchzip {
       url = "https://github.com/WorksApplications/SudachiDict/releases/download/v${version}/sudachi-dictionary-${version}-full.zip";
-      hash = "sha256-XG7zusuqDYl5q6OERDLwd9M7N7iZEvIgIuCkEhVMZiw=";
+      hash = "sha256-5z8/OHLtX+oezaAh1CzS7y+WAFUJyhp2vuprXsQreoY=";
     };
   };
 in
diff --git a/pkgs/development/python-modules/sudachidict/default.nix b/pkgs/development/python-modules/sudachidict/default.nix
index 64639a43a642..b018c9cc98dc 100644
--- a/pkgs/development/python-modules/sudachidict/default.nix
+++ b/pkgs/development/python-modules/sudachidict/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "WorksApplications";
     repo = "SudachiDict";
     tag = "v${version}";
-    hash = "sha256-2YI/9y222/mbzDi/3GgwPjAdwnH8qw7viuaQnrVqsZA=";
+    hash = "sha256-yFVbEad+edTs8KwqkFWznY8bezo7MbqKf6LyY24kgag=";
   };
 
   sourceRoot = "${src.name}/python";
@@ -35,6 +35,8 @@ buildPythonPackage rec {
 
   dependencies = [ sudachipy ];
 
+  pythonRelaxDeps = [ "sudachipy" ];
+
   # we need to prepare some files before the build
   # https://github.com/WorksApplications/SudachiDict/blob/develop/package_python.sh
   preBuild = ''
