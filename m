From: "Daniel Fullmer" <danielrf12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.systemd: 231 -> 233
Date: Mon, 05 Jun 2017 03:32:49 +0000
Message-ID: <26386.patch.970ad2b93afb@nixpkgs.nixlore.dev>
In-Reply-To: <26386@nixpkgs.nixlore.dev>
References: <26386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26386/commits/970ad2b93afb67df8e9b557763aa5ef62eecd916
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0a1d8932972f..6a3b424780b9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -24043,21 +24043,18 @@ in {
   };
 
   systemd = buildPythonPackage rec {
-    version = "231";
+    version = "233";
     name = "python-systemd-${version}";
 
     src = pkgs.fetchurl {
       url = "https://github.com/systemd/python-systemd/archive/v${version}.tar.gz";
-      sha256 = "1sifq7mdg0y5ngab8vjy8995nz9c0hxny35dxs5qjx0k0hyzb71c";
+      sha256 = "1ryzv0d5y448mxpf2cx97rk0403w2w44bha8rqgww1fasx0c9dgg";
     };
 
     buildInputs = with pkgs; [ systemd pkgconfig ];
 
-    patchPhase = ''
-      substituteInPlace setup.py \
-          --replace "/usr/include" "${pkgs.systemd.dev}/include"
-      echo '#include <time.h>' >> systemd/pyutil.h
-    '';
+    # Certain tests only run successfully on a machine w/ systemd.
+    doCheck = false;
 
     meta = {
       description = "Python module for native access to the systemd facilities";
