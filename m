From: =?utf-8?q?Matija_=C5=A0uklje?= <matija@suklje.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Eventlist: Added more dependencies.
Date: Sun, 06 Oct 2013 22:13:07 +0000
Message-ID: <1051.patch.525a6fc8a820@nixpkgs.nixlore.dev>
In-Reply-To: <1051@nixpkgs.nixlore.dev>
References: <1051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1051/commits/525a6fc8a820d2b1fce2a22b25b9cb99be31773d
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/eventlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/eventlist/default.nix b/pkgs/applications/office/eventlist/default.nix
index 8ad125767969..5a8d761bb501 100644
--- a/pkgs/applications/office/eventlist/default.nix
+++ b/pkgs/applications/office/eventlist/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, kdelibs, kdepimlibs, akonadi }:
+{ stdenv, fetchurl, kdelibs, kdepimlibs, akonadi, gettext }:
 
 stdenv.mkDerivation rec {
   name = "eventlist-0.6.96";
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  buildInputs = [ kdelibs ];
+  buildInputs = [ kdelibs kdepimlibs akonadi gettext ];
 
   meta = {
     inherit (kdelibs.meta) platforms;
