From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] lzma-conduit: broken on 32bit linux, see #5313
Date: Sat, 17 Jan 2015 10:38:17 +0000
Message-ID: <5811.patch.6425765553ab@nixpkgs.nixlore.dev>
In-Reply-To: <5811@nixpkgs.nixlore.dev>
References: <5811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5811/commits/6425765553ab9e9198842f9fc94514ff29ab9aae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4709c950f0c369abf982f73b7d3333ba1cfd0c3b)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/development/libraries/haskell/lzma-conduit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/lzma-conduit/default.nix b/pkgs/development/libraries/haskell/lzma-conduit/default.nix
index f93a53c8670f..9b80409ddd42 100644
--- a/pkgs/development/libraries/haskell/lzma-conduit/default.nix
+++ b/pkgs/development/libraries/haskell/lzma-conduit/default.nix
@@ -20,5 +20,6 @@ cabal.mkDerivation (self: {
     description = "Conduit interface for lzma/xz compression";
     license = self.stdenv.lib.licenses.bsd3;
     platforms = self.ghc.meta.platforms;
+    broken = self.stdenv.isLinux && self.stdenv.isi686;
   };
 })
