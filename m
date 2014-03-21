From: "Jacob Hinkle" <jacob.hinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove pkgs from slrn. Use stdenv.lib instead
Date: Fri, 21 Mar 2014 20:35:57 +0000
Message-ID: <1996.patch.941682efba95@nixpkgs.nixlore.dev>
In-Reply-To: <1996@nixpkgs.nixlore.dev>
References: <1996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1996/commits/941682efba9524e4d9ef5e111f5b708a5beb68eb
X-GitHub-Login: jacobhinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/newsreaders/slrn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/newsreaders/slrn/default.nix b/pkgs/applications/networking/newsreaders/slrn/default.nix
index e079e9d9a9f9..c933460af43b 100644
--- a/pkgs/applications/networking/newsreaders/slrn/default.nix
+++ b/pkgs/applications/networking/newsreaders/slrn/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgs,
+{ stdenv, fetchurl,
 slang, ncurses
 }:
 
@@ -26,6 +26,6 @@ stdenv.mkDerivation {
   meta = {
     description = "The slrn (S-Lang read news) newsreader";
     homepage = http://slrn.sourceforge.net/index.html;
-    license = pkgs.lib.licenses.gpl2;
+    license = stdenv.lib.licenses.gpl2;
   };
 }
