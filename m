From: "montag451" <montag451@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aptly: use wrapProgram instead of propagatedUserEnvPkgs
Date: Mon, 21 Nov 2016 22:59:24 +0000
Message-ID: <20622.patch.36a40ff85667@nixpkgs.nixlore.dev>
In-Reply-To: <20622@nixpkgs.nixlore.dev>
References: <20622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20622/commits/36a40ff85667b1763821ab11cf05d6409790d198
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/aptly/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/aptly/default.nix b/pkgs/tools/misc/aptly/default.nix
index b1dd71a8882f..b61bd1a80c6a 100644
--- a/pkgs/tools/misc/aptly/default.nix
+++ b/pkgs/tools/misc/aptly/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, gnupg1compat, bzip2, xz, graphviz }:
+{ stdenv, buildGoPackage, fetchFromGitHub, makeWrapper, gnupg1compat, bzip2, xz, graphviz }:
 
 buildGoPackage rec {
   name = "aptly-${version}";
@@ -15,12 +15,17 @@ buildGoPackage rec {
   goPackagePath = "github.com/smira/aptly";
   goDeps = ./deps.nix;
 
+  buildInputs = [ makeWrapper ];
+
   postInstall = ''
     rm $bin/bin/man
+    wrapProgram "$bin/bin/aptly" \
+      --prefix PATH ":" "${gnupg1compat}/bin" \
+      --prefix PATH ":" "${bzip2.bin}/bin" \
+      --prefix PATH ":" "${xz.bin}/bin" \
+      --prefix PATH ":" "${graphviz}/bin"
   '';
 
-  propagatedUserEnvPkgs = [ gnupg1compat bzip2.bin xz.bin graphviz ];
-
   meta = with stdenv.lib; {
     homepage = https://www.aptly.info;
     description = "Debian repository management tool";
