From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@maschinenpsychologe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unison: use ocaml 4.02
Date: Tue, 26 Jul 2016 17:07:43 +0000
Message-ID: <17278.patch.6b37d7c8dc6f@nixpkgs.nixlore.dev>
In-Reply-To: <17278@nixpkgs.nixlore.dev>
References: <17278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17278/commits/6b37d7c8dc6fc797c8e684319541d2a3d8c935ec
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The format values of ocaml 4.01 and 4.02 are not compatible.
As most distributions now use 4.02 NixOS should also build
unison with 4.02 to be compatible.

ref: #17209
ref: https://bugs.archlinux.org/task/43241

Signed-off-by: Maximilian Güntner <code@maschinenpsychologe.de>
---
 pkgs/applications/networking/sync/unison/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
index fb122ee2bd78..87446d80015e 100644
--- a/pkgs/applications/networking/sync/unison/default.nix
+++ b/pkgs/applications/networking/sync/unison/default.nix
@@ -1,6 +1,9 @@
-{stdenv, fetchurl, ocaml, lablgtk, fontschumachermisc, xset, makeWrapper, ncurses
+{stdenv, fetchurl, pkgs, ocaml, lablgtk, fontschumachermisc, xset, makeWrapper, ncurses
 , enableX11 ? true}:
 
+let
+  ocaml = pkgs.ocaml_4_02;
+in
 stdenv.mkDerivation (rec {
 
   name = "unison-2.48.4";
