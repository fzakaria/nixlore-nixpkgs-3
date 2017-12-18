From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fixup! libva, libva-utils and vaapiIntel: split into v1 and v2
Date: Mon, 18 Dec 2017 08:08:27 +0000
Message-ID: <32796.patch.36c290c4d114@nixpkgs.nixlore.dev>
In-Reply-To: <32796@nixpkgs.nixlore.dev>
References: <32796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32796/commits/36c290c4d11433d1c0c7388b5ae061d6dfad75a2
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libva/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
index 5cf8fada21f7..ea708b022c74 100644
--- a/pkgs/development/libraries/libva/default.nix
+++ b/pkgs/development/libraries/libva/default.nix
@@ -12,6 +12,7 @@ let
 
   generic = version: sha256: minimal: stdenv.mkDerivation rec {
     name = "libva-${lib.optionalString (!minimal) "full-"}${version}";
+    inherit version;
 
     src = fetchFromGitHub {
       owner  = "01org";
@@ -38,8 +39,6 @@ let
       "dummy_drv_video_ladir=$(out)/lib/dri"
     ];
 
-    passthru = { inherit version; };
-
     meta = with stdenv.lib; {
       description = "VAAPI library: Video Acceleration API";
       homepage = http://www.freedesktop.org/wiki/Software/vaapi;
