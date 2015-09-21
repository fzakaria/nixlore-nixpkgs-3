From: "Tony White" <white.tw.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sddm - 12.0 Version bump
Date: Mon, 21 Sep 2015 14:34:41 +0000
Message-ID: <9979.patch.e52220b92128@nixpkgs.nixlore.dev>
In-Reply-To: <9979@nixpkgs.nixlore.dev>
References: <9979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9979/commits/e52220b92128245e31bc13c6401685e57cd6ac05
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/sddm/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
index ad2c885e4966..bff8018d0f5e 100644
--- a/pkgs/applications/display-managers/sddm/default.nix
+++ b/pkgs/applications/display-managers/sddm/default.nix
@@ -2,7 +2,7 @@
 , libXdmcp, libXau, qt5, pam, systemd }:
 
 let
-  version = "0.11.0";
+  version = "0.12.0";
 in
 stdenv.mkDerivation rec {
   name = "sddm-${version}";
@@ -11,20 +11,13 @@ stdenv.mkDerivation rec {
     owner = "sddm";
     repo = "sddm";
     rev = "v${version}";
-    sha256 = "1s1gm0xvgwzrpxgni3ngdj8phzg21gkk1jyiv2l2i5ayl0jdm7ig";
+    sha256 = "09amr61srvl52nvxlqqgs9fzn33pc2gjv5hc83gxx43x6q2j19gg";
   };
 
   nativeBuildInputs = [ cmake pkgconfig qt5.tools makeWrapper ];
 
   buildInputs = [ libxcb libpthreadstubs libXdmcp libXau qt5.base pam systemd ];
 
-  patches = [ (fetchpatch {
-                url = "https://github.com/sddm/sddm/commit/9bc21ee7da5de6b2531d47d1af4d7b0a169990b9.patch";
-                sha256 = "1pda0wf4xljdadja7iyh5c48h0347imadg9ya1dw5slgb7w1d94l";
-              })
-              ./cmake_paths.patch
-            ];
-
   cmakeFlags = [ "-DCONFIG_FILE=/etc/sddm.conf" ];
 
   preConfigure = ''
