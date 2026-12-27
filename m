From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vfblib: use pythonRelaxBuildSystem
Date: Sun, 27 Dec 2026 10:24:17 +0000
Message-ID: <607983.patch.947e33832a00@nixpkgs.nixlore.dev>
In-Reply-To: <607983@nixpkgs.nixlore.dev>
References: <607983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607983/commits/947e33832a00a889909ee00609df099b49a1f2e8
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vfblib/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/vfblib/default.nix b/pkgs/development/python-modules/vfblib/default.nix
index 22ba72d7abb8..ee355e208aa0 100644
--- a/pkgs/development/python-modules/vfblib/default.nix
+++ b/pkgs/development/python-modules/vfblib/default.nix
@@ -25,11 +25,6 @@ buildPythonPackage rec {
     hash = "sha256-NgOYdq2aSGNbH1Rm0cpUSuDW3eCMPlTCtR3UA1osAHo=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.13.12,<0.14" "uv_build"
-  '';
-
   build-system = [
     uv-build
   ];
@@ -43,6 +38,8 @@ buildPythonPackage rec {
     defcon
   ];
 
+  pythonRelaxBuildSystem = [ "uv-build" ];
+
   pythonRelaxDeps = [
     "ufonormalizer"
     "fonttools"
