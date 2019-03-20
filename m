From: "linarcx" <linarcx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ir-standard-fonts: init at v0.0.3
Date: Wed, 20 Mar 2019 06:04:50 +0000
Message-ID: <57943.patch.ae3baceac275@nixpkgs.nixlore.dev>
In-Reply-To: <57943@nixpkgs.nixlore.dev>
References: <57943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57943/commits/ae3baceac275d14e841b45db47627c8a7ef6f9ef
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/ir-standard-fonts/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/ir-standard-fonts/default.nix b/pkgs/data/fonts/ir-standard-fonts/default.nix
index d3e3d18335b9..af1392e9d5e2 100644
--- a/pkgs/data/fonts/ir-standard-fonts/default.nix
+++ b/pkgs/data/fonts/ir-standard-fonts/default.nix
@@ -1,11 +1,12 @@
 { stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  name = "ir-standard-fonts";
+  pname = "ir-standard-fonts";
+  version= "unstable-2017-01-21";
 
   src = fetchFromGitHub {
     owner = "morealaz";
-    repo = "ir-standard-fonts";
+    repo = pname;
     rev = "d36727d6c38c23c01b3074565667a2fe231fe18f";
     sha256 = "1ks9q1r1gk2517yfr1fbgrdbgw0w97i4am6jqn5ywpgm2xd03yg1";
   };
@@ -17,8 +18,9 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     homepage = https://github.com/morealaz/ir-standard-fonts;
-    description = "Iran Supreme Council of Information and Communication Technology (SCICT) standard Persian fonts series.";
-    license = licenses.unlicense;
+    description = "Iran Supreme Council of Information and Communication Technology (SCICT) standard Persian fonts series";
+    # License information is unavailable.
+    license = licenses.unfree;
     platforms = platforms.all;
     maintainers = [ maintainers.linarcx ];
   };
