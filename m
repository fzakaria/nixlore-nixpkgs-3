From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sudachidict: 20260428 -> 20261015
Date: Sun, 27 Dec 2026 23:52:59 +0000
Message-ID: <608276.patch.84aaae3c4d7d@nixpkgs.nixlore.dev>
In-Reply-To: <608276@nixpkgs.nixlore.dev>
References: <608276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608276/commits/84aaae3c4d7d51488de652ce650686d3a26fec3c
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
 pkgs/development/python-modules/sudachidict/default.nix | 6 +++++-
 2 files changed, 9 insertions(+), 5 deletions(-)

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
index 64639a43a642..f7b6498148fc 100644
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
@@ -35,6 +35,10 @@ buildPythonPackage rec {
 
   dependencies = [ sudachipy ];
 
+  # setup.py still pins sudachipy<0.7, but this dictionary is in the V1 format
+  # that only sudachipy>=0.7 can read
+  pythonRelaxDeps = [ "sudachipy" ];
+
   # we need to prepare some files before the build
   # https://github.com/WorksApplications/SudachiDict/blob/develop/package_python.sh
   preBuild = ''
