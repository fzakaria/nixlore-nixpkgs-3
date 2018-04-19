From: "nocent" <nocent@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Added version info, set compatible platforms
Date: Thu, 19 Apr 2018 19:18:52 +0000
Message-ID: <39171.patch.0ada4b37d772@nixpkgs.nixlore.dev>
In-Reply-To: <39171@nixpkgs.nixlore.dev>
References: <39171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39171/commits/0ada4b37d7728f74f6077f503ced5d0c18c134f7
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @nlewo and @Infinisil
---
 pkgs/applications/editors/bonzomatic/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/bonzomatic/default.nix b/pkgs/applications/editors/bonzomatic/default.nix
index 57aa381e68c5..9f1db1464482 100644
--- a/pkgs/applications/editors/bonzomatic/default.nix
+++ b/pkgs/applications/editors/bonzomatic/default.nix
@@ -1,14 +1,14 @@
 { stdenv, makeWrapper, fetchFromGitHub, cmake, alsaLib, mesa_glu, libXcursor, libXinerama, libXrandr, xorgserver }:
 
-let
-  name = "bonzomatic";
-in stdenv.mkDerivation {
-  inherit name;
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "bonzomatic";
+  version = "2018-03-29";
 
   src = fetchFromGitHub {
-    repo = name;
     owner = "Gargaj";
-    rev = "2018-03-29";
+    repo = pname;
+    rev = version;
     sha256 = "12mdfjvbhdqz1585772rj4cap8m4ijfci6ib62jysxjf747k41fg";
   };
 
@@ -25,7 +25,6 @@ in stdenv.mkDerivation {
       unfreeRedistributable # contains libbass.so in repository
     ];
     maintainers = [ maintainers.nocent ];
-    platforms = platforms.linux;
+    platforms = [ "i686-linux" "x86_64-linux" ];
   };
 }
-
