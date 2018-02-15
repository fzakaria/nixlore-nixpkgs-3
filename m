From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] caprice32: unstable-2018-02-10
Date: Thu, 15 Feb 2018 16:03:45 +0000
Message-ID: <35008.patch.95ef2ccb7f10@nixpkgs.nixlore.dev>
In-Reply-To: <35008@nixpkgs.nixlore.dev>
References: <35008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35008/commits/95ef2ccb7f100957b3ec0d29e3343909a2458e19
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                       |  2 +-
 pkgs/misc/emulators/caprice32/default.nix | 12 +++++-------
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 3b106a7411b8..3c26926afd73 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -260,7 +260,7 @@
   gavin = "Gavin Rogers <gavin@praxeology.co.uk>";
   gebner = "Gabriel Ebner <gebner@gebner.org>";
   geistesk = "Alvar Penning <post@0x21.biz>";
-  bignaux = "Ronan Bignaux <ronan@aimao.org>";
+  genesis = "Ronan Bignaux <ronan@aimao.org>";
   georgewhewell = "George Whewell <georgerw@gmail.com>";
   gilligan = "Tobias Pflug <tobias.pflug@gmail.com>";
   giogadi = "Luis G. Torres <lgtorres42@gmail.com>";
diff --git a/pkgs/misc/emulators/caprice32/default.nix b/pkgs/misc/emulators/caprice32/default.nix
index c00be16a332e..5928d53d5422 100644
--- a/pkgs/misc/emulators/caprice32/default.nix
+++ b/pkgs/misc/emulators/caprice32/default.nix
@@ -2,16 +2,14 @@
 
 stdenv.mkDerivation rec {
 
-  pname = "caprice32";
-  version = "2018-02-10";
+  repo = "caprice32";
+  version = "unstable-2018-02-10";
   rev = "53de69543300f81af85df32cbd21bb5c68cab61e";
-  short_rev = "${builtins.substring 0 7 rev}";
-  name = "${pname}-${version}-${short_rev}";
+  name = "${repo}-${version}";
 
   src = fetchFromGitHub {
-    inherit rev;
+    inherit rev repo;
     owner = "ColinPitrat";
-    repo  = "caprice32";
     sha256 = "12yv56blm49qmshpk4mgc802bs51wv2ra87hmcbf2wxma39c45fy";
   };
 
@@ -21,7 +19,7 @@ stdenv.mkDerivation rec {
     description = "A complete emulation of CPC464, CPC664 and CPC6128";
     homepage = https://github.com/ColinPitrat/caprice32 ;
     license = licenses.gpl2;
-    maintainers = [ maintainers.bignaux ];
+    maintainers = [ maintainers.genesis ];
     platforms = platforms.linux;
   };
 
