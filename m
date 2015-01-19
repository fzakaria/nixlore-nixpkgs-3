From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update vnstat 1.11 -> 1.13
Date: Mon, 19 Jan 2015 01:48:55 +0000
Message-ID: <5839.patch.baef95ebd1e1@nixpkgs.nixlore.dev>
In-Reply-To: <5839@nixpkgs.nixlore.dev>
References: <5839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5839/commits/baef95ebd1e13360eb5c6a28abef5596f78c8ae0
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/vnstat/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/vnstat/default.nix b/pkgs/applications/networking/vnstat/default.nix
index 6d4306044a41..d3ee682329d0 100644
--- a/pkgs/applications/networking/vnstat/default.nix
+++ b/pkgs/applications/networking/vnstat/default.nix
@@ -1,11 +1,11 @@
 {stdenv, fetchurl, ncurses}:
 
 stdenv.mkDerivation rec {
-  name = "vnstat-1.11";
+  name = "vnstat-1.13";
 
   src = fetchurl {
     url = "http://humdi.net/vnstat/${name}.tar.gz";
-    sha256 = "09p0mlf49zzmh6jzwyvzd9k3jv7bl8i6w8xl65ns3dmv2zc7c65p";
+    sha256 = "1kcrxpvp3al1j6kh7k69vwva6kd1ba32wglx95gv55dixfcjakkg";
   };
 
   installPhase = ''
@@ -22,5 +22,6 @@ stdenv.mkDerivation rec {
     homepage = http://humdi.net/vnstat/;
     license = stdenv.lib.licenses.gpl2Plus;
     description = "Console-based network statistics utility for Linux";
+    maintainers = with stdenv.lib.maintainers; [ nckx ];
   };
 }
