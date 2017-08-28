From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud-client: nitpicks
Date: Mon, 28 Aug 2017 19:39:18 +0000
Message-ID: <28645.patch.57d8329eb997@nixpkgs.nixlore.dev>
In-Reply-To: <28645@nixpkgs.nixlore.dev>
References: <28645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28645/commits/57d8329eb997a62c4b740175cca2db6059c26075
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/nextcloud-client/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
index d56e5142feb4..d369ec63a948 100644
--- a/pkgs/applications/networking/nextcloud-client/default.nix
+++ b/pkgs/applications/networking/nextcloud-client/default.nix
@@ -14,12 +14,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig cmake ];
   buildInputs = [ qtbase qtwebkit qtkeychain sqlite ];
 
-  cmakeFlags = [
-    "-UCMAKE_INSTALL_LIBDIR"
-  ];
-
   preConfigure = ''
-    cmakeFlags="$cmakeFlags -DOEM_THEME_DIR=$(realpath ./nextcloudtheme) ../client"
+    cmakeFlagsArray+=("-UCMAKE_INSTALL_LIBDIR" "-DOEM_THEME_DIR=$(realpath ./nextcloudtheme)" "../client")
   '';
 
   meta = with stdenv.lib; {
