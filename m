From: "Ram Kromberg" <ramkromberg@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vifm: groff -> mandoc
Date: Sun, 18 Sep 2016 22:52:06 +0000
Message-ID: <18749.patch.0adabf3a1bd3@nixpkgs.nixlore.dev>
In-Reply-To: <18749@nixpkgs.nixlore.dev>
References: <18749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18749/commits/0adabf3a1bd35768d49b194f9a716804ed49b50b
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/vifm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/vifm/default.nix b/pkgs/applications/misc/vifm/default.nix
index 2e8f747e724c..95f5db7aeced 100644
--- a/pkgs/applications/misc/vifm/default.nix
+++ b/pkgs/applications/misc/vifm/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl
 , pkgconfig
 , ncurses, libX11
-, utillinux, file, which, groff
+, utillinux, file, which, mandoc
 }:
 
 stdenv.mkDerivation rec {
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ ncurses libX11 utillinux file which groff ];
+  buildInputs = [ ncurses libX11 utillinux file which mandoc ];
 
   meta = with stdenv.lib; {
     description = "A vi-like file manager";
