From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] minizincide: https, touchup, don't volunteer others to maintain haha :P
Date: Sat, 01 Dec 2018 19:50:26 +0000
Message-ID: <51339.patch.3d5ee8648846@nixpkgs.nixlore.dev>
In-Reply-To: <51339@nixpkgs.nixlore.dev>
References: <51339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51339/commits/3d5ee8648846b3f36038d1197a2882fd9cca8538
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/minizinc/ide.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
index 1bfb0726d6a2..9e4edc236df9 100644
--- a/pkgs/development/tools/minizinc/ide.nix
+++ b/pkgs/development/tools/minizinc/ide.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "MiniZinc";
     repo = "MiniZincIDE";
-    rev = version; # XXX chance it//revisit: "3d66971a0cad6edbe797f4dd940229d38e5bfe3d"; # tags on the repo are disappearing: See https://github.com/MiniZinc/libminizinc/issues/257
+    rev = version;
     sha256 = "1hanq7c6li59awlwghgvpd8w93a7zb6iw7p4062nphnbd1dmg92f";
   };
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with stdenv.lib; {
-    homepage = http://www.minizinc.org/;
+    homepage = https://www.minizinc.org/;
     description = "IDE for MiniZinc, a medium-level constraint modelling language.";
 
     longDescription = ''
@@ -37,6 +37,6 @@ stdenv.mkDerivation {
 
     license = licenses.mpl20;
     platforms = platforms.linux;
-    maintainers = [ maintainers.sheenobu ];
+    maintainers = [ maintainers.dtzWill ];
   };
 }
