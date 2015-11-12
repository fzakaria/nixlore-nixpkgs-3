From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ranger: fix paths to w3m and share
Date: Thu, 12 Nov 2015 21:21:14 +0000
Message-ID: <10995.patch.3c004148fa56@nixpkgs.nixlore.dev>
In-Reply-To: <10995@nixpkgs.nixlore.dev>
References: <10995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10995/commits/3c004148fa566212ac176937ecaa70ce0935a464
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ranger/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
index c6bc87ce13d4..5fcb028f0cd9 100644
--- a/pkgs/applications/misc/ranger/default.nix
+++ b/pkgs/applications/misc/ranger/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, python, fetchurl }:
+{ stdenv, fetchurl, buildPythonPackage, python, w3m }:
 
 buildPythonPackage rec {
   name = "ranger-1.7.1";
@@ -17,4 +17,14 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = with python.modules; [ curses ];
+
+  preConfigure = ''
+    substituteInPlace ranger/ext/img_display.py \
+      --replace /usr/lib/w3m ${w3m}/libexec/w3m
+
+    for i in ranger/config/rc.conf doc/config/rc.conf ; do
+      substituteInPlace $i --replace /usr/share $out/share
+    done
+  '';
+
 }
