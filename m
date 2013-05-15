From: "Rommel M. Martinez" <rmm@meta.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pinentry: enable qt4
Date: Wed, 15 May 2013 03:57:49 +0000
Message-ID: <534.patch.01fd6a770b77@nixpkgs.nixlore.dev>
In-Reply-To: <534@nixpkgs.nixlore.dev>
References: <534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534/commits/01fd6a770b777563f4aa8dc47f5bb85c4787f8eb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pinentry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index 543c5d81ba1a..07026f6f2a19 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -1,7 +1,7 @@
 { fetchurl, stdenv, pkgconfig, glib
 , useGtk ? true, gtk
 , useNcurses ? true, ncurses
-, useQt4 ? false, qt4 }:
+, useQt4 ? true, qt4 }:
 
 assert useGtk || useNcurses || useQt4;
 
