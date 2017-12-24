From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calcurse: 4.2.0 -> 4.3.0
Date: Sun, 24 Dec 2017 19:21:05 +0000
Message-ID: <33036.patch.8f23d2972756@nixpkgs.nixlore.dev>
In-Reply-To: <33036@nixpkgs.nixlore.dev>
References: <33036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33036/commits/8f23d297275602d7374687e5e43f213b29827809
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calcurse/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/calcurse/default.nix b/pkgs/applications/misc/calcurse/default.nix
index 3f22d1629e27..917c190076f0 100644
--- a/pkgs/applications/misc/calcurse/default.nix
+++ b/pkgs/applications/misc/calcurse/default.nix
@@ -2,19 +2,19 @@
 
 stdenv.mkDerivation rec {
   name = "calcurse-${version}";
-  version = "4.2.2";
+  version = "4.3.0";
 
   src = fetchurl {
     url = "http://calcurse.org/files/${name}.tar.gz";
-    sha256 = "0il0y06akdqgy0f9p40m4x6arn66nh7sr1w1i41bszycs7div266";
+    sha256 = "16jzg0nasnxdlz23i121x41pq5kbxmjzk52c5d863rg117fc7v1i";
   };
 
   buildInputs = [ncurses gettext python3 ];
   nativeBuildInputs = [ makeWrapper ];
 
   postInstall = ''
-    makeWrapper ${python3}/bin/python3 $out/bin/calcurse-caldav 
-      '';
+    makeWrapper ${python3}/bin/python3 $out/bin/calcurse-caldav
+  '';
 
   meta = with stdenv.lib; {
     description = "A calendar and scheduling application for the command line";
