From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/28] Update tinc to 1.1-pre10
Date: Wed, 27 Aug 2014 14:48:49 +0000
Message-ID: <3816.patch.33cb7be8aa1e@nixpkgs.nixlore.dev>
In-Reply-To: <3816@nixpkgs.nixlore.dev>
References: <3816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3816/commits/33cb7be8aa1ec6c0276b8e012d6b1dc6be24567f
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tinc/1.1-git.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/tinc/1.1-git.nix b/pkgs/tools/networking/tinc/1.1-git.nix
index a632dc5e28e4..dd80a094f818 100644
--- a/pkgs/tools/networking/tinc/1.1-git.nix
+++ b/pkgs/tools/networking/tinc/1.1-git.nix
@@ -5,15 +5,14 @@ stdenv.mkDerivation rec {
   name = "tinc-${version}";
 
   src = fetchgit {
-  	url = "https://github.com/gsliepen/tinc.git";
-  	rev = "ef8efdfff1de2b18092f9d4f383e3f2898bf86cd";
+    url = "https://github.com/gsliepen/tinc.git";
+    rev = "09e000ba54fd4a4ffe3e5c15ee7aeadac35d6996";
+    sha256 = "7f56b7a026776966ca9e7ebabde3659168fde305ad3af5b8605adc4e066000f6";
   };
 
   buildInputs = [ ncurses zlib libtool lzo readline openssl autoconf automake gcc gettext texinfo];
 
   preConfigure = ''
-    sed -i -e "s/AM_PATH_LIBGCRYPT/#AM_PATH_LIBGCRYPT/g" configure.ac
-    sed -i -e "s/@LIBGCRYPT_LIBS@/#/g" src/Makefile.am
     autoreconf -fsi
   '';
 
