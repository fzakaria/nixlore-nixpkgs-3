From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.zfec: patch out argparse dependency
Date: Tue, 08 Jan 2019 02:36:06 +0000
Message-ID: <53616.patch.6a65250e4011@nixpkgs.nixlore.dev>
In-Reply-To: <53616@nixpkgs.nixlore.dev>
References: <53616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53616/commits/6a65250e401115ed90ed76971cb400ad28666a7d
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `argparse` stopped doing anything a while ago, we'll just patch it
out of setup.py and nobody will notice.
---
 pkgs/development/python-modules/zfec/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zfec/default.nix b/pkgs/development/python-modules/zfec/default.nix
index caca5be7b9fe..0e18de7d5026 100644
--- a/pkgs/development/python-modules/zfec/default.nix
+++ b/pkgs/development/python-modules/zfec/default.nix
@@ -3,7 +3,6 @@
 , fetchPypi
 , setuptoolsDarcs
 , pyutil
-, argparse
 , isPyPy
 }:
 
@@ -18,7 +17,12 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ setuptoolsDarcs ];
-  propagatedBuildInputs = [ pyutil argparse ];
+  propagatedBuildInputs = [ pyutil ];
+
+  # argparse is in the stdlib but zfec doesn't know that.
+  postPatch = ''
+    sed -i -e '/argparse/d' setup.py
+  '';
 
   meta = with stdenv.lib; {
     homepage = http://allmydata.org/trac/zfec;
