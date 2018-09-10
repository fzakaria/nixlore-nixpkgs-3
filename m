From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.{pyocr,pypillowfight}: fix homepage
Date: Mon, 10 Sep 2018 15:40:51 +0000
Message-ID: <46487.patch.46cd67e6a194@nixpkgs.nixlore.dev>
In-Reply-To: <46487@nixpkgs.nixlore.dev>
References: <46487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46487/commits/46cd67e6a194dcfcac62cfe8191748d05497713a
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyocr/default.nix         | 2 +-
 pkgs/development/python-modules/pypillowfight/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyocr/default.nix b/pkgs/development/python-modules/pyocr/default.nix
index d5676f7e5fa8..47a73c9c80af 100644
--- a/pkgs/development/python-modules/pyocr/default.nix
+++ b/pkgs/development/python-modules/pyocr/default.nix
@@ -60,7 +60,7 @@ buildPythonPackage rec {
   checkPhase = "pytest";
 
   meta = {
-    inherit (src) homepage;
+    inherit (src.meta) homepage;
     description = "A Python wrapper for Tesseract and Cuneiform";
     license = lib.licenses.gpl3Plus;
   };
diff --git a/pkgs/development/python-modules/pypillowfight/default.nix b/pkgs/development/python-modules/pypillowfight/default.nix
index b1f0a1a8461a..76503122a1b1 100644
--- a/pkgs/development/python-modules/pypillowfight/default.nix
+++ b/pkgs/development/python-modules/pypillowfight/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   meta = with stdenv.lib; {
     description = "Library containing various image processing algorithms";
-    inherit (src) homepage;
+    inherit (src.meta) homepage;
     license = licenses.gpl3Plus;
   };
 }
