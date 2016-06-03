From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-gtk-theme: 2016-05-14 -> 2016-06-02
Date: Fri, 03 Jun 2016 11:31:45 +0000
Message-ID: <15954.patch.0e86697f756b@nixpkgs.nixlore.dev>
In-Reply-To: <15954@nixpkgs.nixlore.dev>
References: <15954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15954/commits/0e86697f756b133ebfb83d0f75d2d90b4ad82885
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20160603113145.xb5THVBhDydxrn2yNMPxB83YpWGUTcXqEpfTtF2pHCA@z>

---
 pkgs/misc/themes/arc/default.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/misc/themes/arc/default.nix b/pkgs/misc/themes/arc/default.nix
index eda2daf15c97..b14746cfec50 100644
--- a/pkgs/misc/themes/arc/default.nix
+++ b/pkgs/misc/themes/arc/default.nix
@@ -1,29 +1,29 @@
-{ stdenv, autoconf, automake, fetchFromGitHub, gnome3, gtk, gtk-engine-murrine, pkgconfig}:
+{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, gnome3, gtk, gtk-engine-murrine }:
 
 stdenv.mkDerivation rec {
-  version = "2016-05-14";
-  name = "arc-gtk-theme-git-${version}";
+  version = "2016-06-02";
+  name = "arc-gtk-theme-${version}";
+
   src = fetchFromGitHub {
     owner = "horst3180";
     repo = "arc-theme";
-    rev = "fb3fe2fc0b280e9d8ca4b5fc5ca23e5b00fcac27";
-    sha256 = "1q844i7bkf75jv9fvf15n47vwvzzbkvhv5ssxl98q8x66dgjwx35";
+    rev = "226098a06b646981022f0e260fd4d3ca64ff5616";
+    sha256 = "1lg2iig1rws2h0p7qy1pavphyzdcchmfdlv126696jczz21d67qm";
   };
 
-  preferLocalBuild = true;
-
-  nativeBuildInputs = [ autoconf automake pkgconfig ];
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
 
   buildInputs = [ gtk-engine-murrine ];
 
-  configureScript = "./autogen.sh";
+  preferLocalBuild = true;
+
   configureFlags = "--with-gnome=${gnome3.version}";
 
   meta = with stdenv.lib; {
     description = "A flat theme with transparent elements for GTK 3, GTK 2 and Gnome-Shell";
     homepage = "https://github.com/horst3180/Arc-theme";
     license = licenses.gpl3;
-    maintainers = [ maintainers.simonvandel ];
     platforms = platforms.linux;
+    maintainers = with maintainers; [ simonvandel romildo ];
   };
 }
