From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixes according to PR
Date: Thu, 15 Feb 2018 16:03:44 +0000
Message-ID: <35008.patch.0fd4f5299a46@nixpkgs.nixlore.dev>
In-Reply-To: <35008@nixpkgs.nixlore.dev>
References: <35008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35008/commits/0fd4f5299a46adb1b51118494c0d4ba94837e0c8
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                       |  2 +-
 pkgs/misc/emulators/caprice32/default.nix | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 3c26926afd73..3b106a7411b8 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -260,7 +260,7 @@
   gavin = "Gavin Rogers <gavin@praxeology.co.uk>";
   gebner = "Gabriel Ebner <gebner@gebner.org>";
   geistesk = "Alvar Penning <post@0x21.biz>";
-  genesis = "Ronan Bignaux <ronan@aimao.org>";
+  bignaux = "Ronan Bignaux <ronan@aimao.org>";
   georgewhewell = "George Whewell <georgerw@gmail.com>";
   gilligan = "Tobias Pflug <tobias.pflug@gmail.com>";
   giogadi = "Luis G. Torres <lgtorres42@gmail.com>";
diff --git a/pkgs/misc/emulators/caprice32/default.nix b/pkgs/misc/emulators/caprice32/default.nix
index f2043d9ae5db..c00be16a332e 100644
--- a/pkgs/misc/emulators/caprice32/default.nix
+++ b/pkgs/misc/emulators/caprice32/default.nix
@@ -3,29 +3,29 @@
 stdenv.mkDerivation rec {
 
   pname = "caprice32";
-  version = "20180210";
+  version = "2018-02-10";
   rev = "53de69543300f81af85df32cbd21bb5c68cab61e";
   short_rev = "${builtins.substring 0 7 rev}";
   name = "${pname}-${version}-${short_rev}";
 
   src = fetchFromGitHub {
+    inherit rev;
     owner = "ColinPitrat";
     repo  = "caprice32";
-    rev = "${rev}";
     sha256 = "12yv56blm49qmshpk4mgc802bs51wv2ra87hmcbf2wxma39c45fy";
   };
 
   postPatch = "substituteInPlace cap32.cfg --replace /usr/local $out";
 
   meta = with stdenv.lib; {
-    description = "a complete emulation of CPC464, CPC664 and CPC6128";
+    description = "A complete emulation of CPC464, CPC664 and CPC6128";
     homepage = https://github.com/ColinPitrat/caprice32 ;
     license = licenses.gpl2;
-    maintainers = [ maintainers.genesis ];
+    maintainers = [ maintainers.bignaux ];
     platforms = platforms.linux;
   };
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ libpng SDL freetype zlib ];
-  makeFlags = [ "GIT_HASH=$(src.rev)" "DESTDIR=$(out)" "prefix=/"];
+  makeFlags = [ "GIT_HASH=${src.rev}" "DESTDIR=$(out)" "prefix=/"];
 }
