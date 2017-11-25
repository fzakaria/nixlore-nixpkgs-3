From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] vdr: clarify why PREFIX can not be used
Date: Sat, 25 Nov 2017 22:28:38 +0000
Message-ID: <32050.patch.56f12a4b7096@nixpkgs.nixlore.dev>
In-Reply-To: <32050@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050/commits/56f12a4b7096e84d5de46699db3bf23ae91f8feb
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/vdr/default.nix b/pkgs/applications/video/vdr/default.nix
index 67886729bf67..0ad0b04e7e4b 100644
--- a/pkgs/applications/video/vdr/default.nix
+++ b/pkgs/applications/video/vdr/default.nix
@@ -14,7 +14,7 @@ let
     inherit (vdr) src;
     buildInputs = [ vdr ];
     preConfigure = "cd PLUGINS/src/${name}";
-    installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
+    installFlags = [ "DESTDIR=$(out)" ];
   };
 
   vdr = stdenv.mkDerivation {
@@ -43,7 +43,10 @@ let
     # plugins uses the same build environment as vdr
     propagatedNativeBuildInputs = [ pkgconfig gettext ];
 
-    installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
+    installFlags = [
+      "DESTDIR=$(out)"
+      "PREFIX=" # needs to be empty, otherwise plugins try to install at same prefix
+    ];
 
     installTargets = [ "install-pc" "install-bin" "install-doc" "install-i18n"
       "install-includes" ];
