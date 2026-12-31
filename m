From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.matplotlib: use pythonRelaxBuildSystemHook
Date: Thu, 31 Dec 2026 11:25:53 +0000
Message-ID: <609787.patch.b145d44cb76b@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/b145d44cb76bc2ecc8e0c1dccacdf73bdee2992d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112553.M2_4S5645rkdhOB-1oBP__rqEH8VhEhQC4vn-r4Jy4o@z>

---
 pkgs/development/python-modules/matplotlib/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 16da9d75b4b9..4d6ae8a2b47d 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -80,6 +80,10 @@ buildPythonPackage (finalAttrs: {
 
   env.XDG_RUNTIME_DIR = "/tmp";
 
+  pythonRelaxBuildSystem = [
+    "setuptools_scm"
+  ];
+
   # Matplotlib tries to find Tcl/Tk by opening a Tk window and asking the
   # corresponding interpreter object for its library paths. This fails if
   # `$DISPLAY` is not set. The fallback option assumes that Tcl/Tk are both
@@ -92,9 +96,6 @@ buildPythonPackage (finalAttrs: {
         --replace-fail "/usr/bin/env python3" "/usr/bin/env pypy3"
     ''
     + ''
-      substituteInPlace pyproject.toml \
-        --replace-fail "setuptools_scm>=7,<10" setuptools_scm
-
       patchShebangs tools
     ''
     + lib.optionalString (stdenv.hostPlatform.isLinux && interactive) ''
