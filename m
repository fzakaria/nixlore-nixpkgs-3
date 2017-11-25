From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] vdr: fix eval of mkPlugin function
Date: Sat, 25 Nov 2017 22:28:29 +0000
Message-ID: <32050.patch.ac694c27723a@nixpkgs.nixlore.dev>
In-Reply-To: <32050@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050/commits/ac694c27723abfbe6c114ce02cbc15b7aa66df6c
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/vdr/default.nix b/pkgs/applications/video/vdr/default.nix
index a04a1b0b8362..210991c086a5 100644
--- a/pkgs/applications/video/vdr/default.nix
+++ b/pkgs/applications/video/vdr/default.nix
@@ -11,7 +11,7 @@ let
 
   mkPlugin = name: stdenv.mkDerivation {
     name = "vdr-${name}-${version}";
-    inherit (vdr) src patches;
+    inherit (vdr) src;
     buildInputs = [ gettext vdr ];
     nativeBuildInputs = [ pkgconfig ];
     preConfigure = "cd PLUGINS/src/${name}";
