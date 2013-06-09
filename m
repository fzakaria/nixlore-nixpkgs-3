From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] glew: install libraries to $out/lib instead of $out/lib64
Date: Sun, 09 Jun 2013 04:51:14 +0000
Message-ID: <604.patch.e094ccc10cab@nixpkgs.nixlore.dev>
In-Reply-To: <604@nixpkgs.nixlore.dev>
References: <604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604/commits/e094ccc10cab3ddf31da47900b64f9d6d7ed11b5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glew/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/glew/default.nix b/pkgs/development/libraries/glew/default.nix
index 77686c9a7de6..ebd60f610576 100644
--- a/pkgs/development/libraries/glew/default.nix
+++ b/pkgs/development/libraries/glew/default.nix
@@ -10,6 +10,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ mesa x11 libXmu libXi ];
 
+  patchPhase = ''
+    sed -i 's|lib64|lib|' config/Makefile.linux
+  '';
+
   installPhase = ''
     GLEW_DEST=$out make install
     mkdir -pv $out/share/doc/glew
