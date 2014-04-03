From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] Update tinc to 1.1-pre10
Date: Thu, 03 Apr 2014 17:17:25 +0000
Message-ID: <2117.patch.9525d3ebb96a@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/9525d3ebb96af6b41212a3951950c853c036a35d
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
 
