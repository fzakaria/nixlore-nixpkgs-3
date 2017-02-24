From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hr: simplify build
Date: Fri, 24 Feb 2017 16:12:26 +0000
Message-ID: <23153.patch.0bc4aea966dd@nixpkgs.nixlore.dev>
In-Reply-To: <23153@nixpkgs.nixlore.dev>
References: <23153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23153/commits/0bc4aea966dd0f5c3f5ae41d0c299c245b3b81a1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hr/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/hr/default.nix b/pkgs/applications/misc/hr/default.nix
index 554cd6a0bf66..2fd56e3c5552 100644
--- a/pkgs/applications/misc/hr/default.nix
+++ b/pkgs/applications/misc/hr/default.nix
@@ -11,20 +11,18 @@ stdenv.mkDerivation rec {
     sha256 = "162vkip2772jl59lschpinimpg4ssiyg7fq0va5cx4d7wldpqmks";
   };
 
-  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
+  dontBuild = true;
+  installFlags = [ "PREFIX=$(out)" "MANPREFIX=$(out)/share" ];
 
-  installPhase = ''
+  preInstall = ''
     mkdir -p $out/{bin,share}
-    sed -i "s,PREFIX=.*,PREFIX=$out," Makefile
-    sed -i "s,MANPREFIX=.*,MANPREFIX=$out/share," Makefile
-    make install
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = https://github.com/LuRsT/hr;
     description = "A horizontal bar for your terminal";
-    license = stdenv.lib.licenses.mit;
-    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
-    platforms = with stdenv.lib.platforms; unix;
+    license = licenses.mit;
+    maintainers = [ maintainers.matthiasbeyer ];
+    platforms = platforms.unix;
   };
 }
