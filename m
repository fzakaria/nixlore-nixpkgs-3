From: "Tommy M. McGuire" <mcguire@crsr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] es: bugfix for man page install
Date: Wed, 24 Jun 2015 16:56:28 +0000
Message-ID: <8488.patch.2d7da5a62e01@nixpkgs.nixlore.dev>
In-Reply-To: <8488@nixpkgs.nixlore.dev>
References: <8488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8488/commits/2d7da5a62e0159eee6cb6e32f19629432be5b27b
X-GitHub-Login: tmmcguire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See Issue #8487.
---
 pkgs/shells/es/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/es/default.nix b/pkgs/shells/es/default.nix
index 236c5d1f00fa..3a4574fb8e16 100644
--- a/pkgs/shells/es/default.nix
+++ b/pkgs/shells/es/default.nix
@@ -25,7 +25,8 @@ stdenv.mkDerivation {
   configureFlags="--with-readline --prefix=$(out) --bindir=$(out)/bin --mandir=$(out)/man";
 
   preInstall = ''
-    mkdir -p $out/{bin,man}
+    mkdir -p $out/bin
+    mkdir -p $out/man/man1
   '';
 
   meta = with stdenv.lib; {
