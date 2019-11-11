From: "tekeri" <47343275+tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] circus: remove directly used python packages arguments
Date: Mon, 11 Nov 2019 07:56:35 +0000
Message-ID: <73199.patch.6eee1d67c70e@nixpkgs.nixlore.dev>
In-Reply-To: <73199@nixpkgs.nixlore.dev>
References: <73199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73199/commits/6eee1d67c70eae95e07b7fe76e206c03c0584dc3
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/circus/default.nix | 7 +++++--
 pkgs/top-level/all-packages.nix          | 2 +-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/circus/default.nix b/pkgs/tools/networking/circus/default.nix
index 72b15f8dada3..10edc92a9951 100644
--- a/pkgs/tools/networking/circus/default.nix
+++ b/pkgs/tools/networking/circus/default.nix
@@ -1,5 +1,8 @@
-{ stdenv, buildPythonApplication, fetchPypi
-, iowait, psutil, pyzmq, tornado_4, mock }:
+{ stdenv, python3Packages }:
+
+let
+  inherit (python3Packages) buildPythonApplication fetchPypi iowait psutil pyzmq tornado_4 mock;
+in
 
 buildPythonApplication rec {
   pname = "circus";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11b24ca781a6..fc6bf2525653 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2309,7 +2309,7 @@ in
     buildGoModule = buildGo112Module;
   };
 
-  circus = python3Packages.callPackage ../tools/networking/circus { };
+  circus = callPackage ../tools/networking/circus { };
 
   # Cleanup before 20.03:
   citrix_receiver = throw "citrix_receiver has been discontinued by Citrix (https://docs.citrix.com/en-us/citrix-workspace-app.html). Please use citrix_workspace.";
