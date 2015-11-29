From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove --disable-x11
Date: Sun, 29 Nov 2015 15:41:37 +0000
Message-ID: <11348.patch.17727cdb6d03@nixpkgs.nixlore.dev>
In-Reply-To: <11348@nixpkgs.nixlore.dev>
References: <11348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11348/commits/17727cdb6d037cf1b735dd8f315f9444b0603cb5
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcaca/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libcaca/default.nix b/pkgs/development/libraries/libcaca/default.nix
index c88e1e210f1b..efd8dac2914a 100644
--- a/pkgs/development/libraries/libcaca/default.nix
+++ b/pkgs/development/libraries/libcaca/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "1x3j6yfyxl52adgnabycr0n38j9hx2j74la0hz0n8cnh9ry4d2qj";
   };
 
-  configureFlags = "--disable-x11 --disable-doc";
+  configureFlags = "--disable-doc";
 
   propagatedBuildInputs = [ ncurses zlib imlib2 pkgconfig libX11 ];
 
