From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gecode: fix meta
Date: Wed, 10 Sep 2014 12:15:24 +0000
Message-ID: <4026.patch.b3594998d3f5@nixpkgs.nixlore.dev>
In-Reply-To: <4026@nixpkgs.nixlore.dev>
References: <4026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4026/commits/b3594998d3f550301c8929509175953cb9326310
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gecode/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gecode/default.nix b/pkgs/development/libraries/gecode/default.nix
index a76c8ed25496..c897609ee595 100644
--- a/pkgs/development/libraries/gecode/default.nix
+++ b/pkgs/development/libraries/gecode/default.nix
@@ -11,11 +11,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ perl ];
 
-  meta = {
-    license = stdenv.lib.licenses.mit;
+  meta = with stdenv.lib; {
+    license = licenses.mit;
     homepage = http://www.gecode.org;
     description = "Toolkit for developing constraint-based systems";
-    platforms = stdenv.lib.platforms.all;
+    platforms = platforms.all;
     maintainers = [ maintainers.manveru ];
   };
 }
