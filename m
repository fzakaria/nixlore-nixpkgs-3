From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wxpython: remove redundant attribute `openglSupport`
Date: Sat, 05 Sep 2015 09:19:42 +0000
Message-ID: <9665.patch.1fff5d7aa269@nixpkgs.nixlore.dev>
In-Reply-To: <9665@nixpkgs.nixlore.dev>
References: <9665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9665/commits/1fff5d7aa26928f9640a124dedf63303e7ba1641
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wxPython/generic.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/wxPython/generic.nix b/pkgs/development/python-modules/wxPython/generic.nix
index 44fe24ae67a3..8990f5cf4d1b 100644
--- a/pkgs/development/python-modules/wxPython/generic.nix
+++ b/pkgs/development/python-modules/wxPython/generic.nix
@@ -28,7 +28,5 @@ buildPythonPackage rec {
     ${python}/bin/${python.executable} setup.py ${stdenv.lib.concatStringsSep " " setupPyBuildFlags} install --prefix=$out
   '';
 
-  inherit openglSupport;
-
   passthru = { inherit wxGTK openglSupport; };
 }
