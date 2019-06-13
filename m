From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apply cleanup
Date: Thu, 13 Jun 2019 13:44:44 +0000
Message-ID: <63082.patch.69e480b36c1c@nixpkgs.nixlore.dev>
In-Reply-To: <63082@nixpkgs.nixlore.dev>
References: <63082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63082/commits/69e480b36c1c25c629fba5aca17decf87e1b2477
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/spades/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/biology/spades/default.nix b/pkgs/applications/science/biology/spades/default.nix
index 2ce657ded2a5..a195f79010a7 100644
--- a/pkgs/applications/science/biology/spades/default.nix
+++ b/pkgs/applications/science/biology/spades/default.nix
@@ -15,15 +15,12 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  postUnpack = ''
-    sourceRoot=''${sourceRoot}/src
-    echo Source root reset to ''${sourceRoot}
-  '';
+  sourceRoot = "${pname}-${version}/src";
 
   meta = with stdenv.lib; {
     description = "St. Petersburg genome assembler: assembly toolkit containing various assembly pipelines";
     license = licenses.gpl2;
-    homepage = http://cab.spbu.ru/software/spades/;
+    homepage = "http://cab.spbu.ru/software/spades/";
     platforms = platforms.unix;
     maintainers = [ maintainers.bzizou ];
   };
