From: "KireevArtur" <kireev.artur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] some corrections for ksh
Date: Mon, 07 Jan 2019 14:22:17 +0000
Message-ID: <53564.patch.f2addd1dc596@nixpkgs.nixlore.dev>
In-Reply-To: <53564@nixpkgs.nixlore.dev>
References: <53564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53564/commits/f2addd1dc596f12e5762e6874a185a3288558678
X-GitHub-Login: kaven96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/ksh/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/shells/ksh/default.nix b/pkgs/shells/ksh/default.nix
index 3f82390e7711..05335a1eb68c 100644
--- a/pkgs/shells/ksh/default.nix
+++ b/pkgs/shells/ksh/default.nix
@@ -1,6 +1,4 @@
-{ stdenv, fetchurl, meson, ninja, fetchFromGitHub, gcc-unwrapped, which, python }:
-
-with import <nixpkgs> {}; 
+{ stdenv, meson, ninja, fetchFromGitHub, which, python }:
 
 stdenv.mkDerivation rec {
   name = "ksh-${version}";
@@ -23,7 +21,7 @@ stdenv.mkDerivation rec {
       provides access to the UNIX system and to many other systems, on the
       many different computers and workstations on which it is implemented. 
     '';
-    homepage = http://www.kornshell.com/i;
+    homepage = https://github.com/att/ast;
     license = licenses.cpl10;
     maintainers = with maintainers; [ ];
     platforms = platforms.all;
@@ -32,4 +30,5 @@ stdenv.mkDerivation rec {
   passthru = {
     shellPath = "/bin/ksh";
   };
-}
\ No newline at end of file
+}
+
