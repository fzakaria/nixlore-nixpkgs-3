From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] img2pdf: take buildPythonApplication and fetchPypi from python3Packages
Date: Thu, 09 Aug 2018 18:55:28 +0000
Message-ID: <44833.patch.363173e14a2a@nixpkgs.nixlore.dev>
In-Reply-To: <44833@nixpkgs.nixlore.dev>
References: <44833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44833/commits/363173e14a2ad1a8246b4d8d8e0c96bdfd35b0d2
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/img2pdf/default.nix | 6 ++++--
 pkgs/top-level/all-packages.nix            | 4 +---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/img2pdf/default.nix b/pkgs/applications/misc/img2pdf/default.nix
index 5a330e86e5ae..9b6ac086efdf 100644
--- a/pkgs/applications/misc/img2pdf/default.nix
+++ b/pkgs/applications/misc/img2pdf/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, buildPythonApplication, fetchPypi, python3Packages }:
+{ stdenv, python3Packages }:
+
+with python3Packages;
 
 buildPythonApplication rec {
   pname = "img2pdf";
@@ -11,7 +13,7 @@ buildPythonApplication rec {
 
   doCheck = false; # needs pdfrw
 
-  propagatedBuildInputs = with python3Packages; [
+  propagatedBuildInputs = [
     pillow
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96b0820b7ef6..9b6a720e2ac1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16856,9 +16856,7 @@ with pkgs;
 
   inherit (nodePackages) imapnotify;
 
-  img2pdf = callPackage ../applications/misc/img2pdf {
-    inherit (python3Packages) buildPythonApplication fetchPypi;
-  };
+  img2pdf = callPackage ../applications/misc/img2pdf { };
 
   # Impressive, formerly known as "KeyJNote".
   impressive = callPackage ../applications/office/impressive { };
