From: "Ruben Maher" <r@rkm.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocaml-modules/dtoa: remove unnecessary createFindLibDestdir
Date: Fri, 05 Jan 2018 00:42:42 +0000
Message-ID: <33443.patch.3ee71d33aa8b@nixpkgs.nixlore.dev>
In-Reply-To: <33443@nixpkgs.nixlore.dev>
References: <33443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33443/commits/3ee71d33aa8ba3e0b891194b6608d9ea6420beea
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dtoa/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dtoa/default.nix b/pkgs/development/ocaml-modules/dtoa/default.nix
index 7c7a73d24794..895126dd938a 100644
--- a/pkgs/development/ocaml-modules/dtoa/default.nix
+++ b/pkgs/development/ocaml-modules/dtoa/default.nix
@@ -20,8 +20,6 @@ stdenv.mkDerivation rec {
 
   inherit (jbuilder) installPhase;
 
-  createFindLibDestdir = true;
-
   hardeningDisable = stdenv.lib.optional stdenv.isDarwin "strictoverflow";
 
   meta = with stdenv.lib; {
