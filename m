From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] yubioath-desktop: add myself as maintainer
Date: Thu, 17 Jan 2019 22:06:21 +0000
Message-ID: <54215.patch.3c2d5eba5f76@nixpkgs.nixlore.dev>
In-Reply-To: <54215@nixpkgs.nixlore.dev>
References: <54215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54215/commits/3c2d5eba5f76de902a75234b97fb646399f7657c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/yubioath-desktop/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/yubioath-desktop/default.nix b/pkgs/applications/misc/yubioath-desktop/default.nix
index 03cc9ef818a9..d1fa28318d00 100644
--- a/pkgs/applications/misc/yubioath-desktop/default.nix
+++ b/pkgs/applications/misc/yubioath-desktop/default.nix
@@ -45,11 +45,12 @@ stdenv.mkDerivation rec {
         --replace 'Exec=yubioath-desktop' "Exec=$out/bin/yubioath-desktop" \
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Yubikey Desktop Authenticator";
 
     homepage = https://www.yubico.com/support/knowledge-base/categories/articles/yubico-authenticator-download/;
 
     license = stdenv.lib.licenses.gpl3;
+    maintainers = with maintainers; [ mic92 ];
   };
 }
