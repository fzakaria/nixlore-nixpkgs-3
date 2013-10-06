From: =?utf-8?q?Matija_=C5=A0uklje?= <matija@suklje.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Eventlist: First working package 0.6.96.
Date: Sun, 06 Oct 2013 22:13:08 +0000
Message-ID: <1051.patch.4f74888a9f8d@nixpkgs.nixlore.dev>
In-Reply-To: <1051@nixpkgs.nixlore.dev>
References: <1051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1051/commits/4f74888a9f8dd6310a3b5a3b00cbc5cbaa05538c
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added boost as buildInputs.
Removed uneeded doCheck.
---
 pkgs/applications/office/eventlist/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/eventlist/default.nix b/pkgs/applications/office/eventlist/default.nix
index 5a8d761bb501..d10133efb55d 100644
--- a/pkgs/applications/office/eventlist/default.nix
+++ b/pkgs/applications/office/eventlist/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, kdelibs, kdepimlibs, akonadi, gettext }:
+{ stdenv, fetchurl, kdelibs, kdepimlibs, akonadi, gettext, boost }:
 
 stdenv.mkDerivation rec {
   name = "eventlist-0.6.96";
@@ -8,9 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "26cc7bd1c465bf1379fd0ba1fa8592eaa62f2553734d1b283e17359103908eea";
   };
 
-  doCheck = true;
-
-  buildInputs = [ kdelibs kdepimlibs akonadi gettext ];
+  buildInputs = [ kdelibs kdepimlibs akonadi gettext boost ];
 
   meta = {
     inherit (kdelibs.meta) platforms;
