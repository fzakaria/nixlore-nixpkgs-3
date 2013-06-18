From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unison: fix build on darwin
Date: Tue, 18 Jun 2013 04:10:01 +0000
Message-ID: <643.patch.f36e31a154c1@nixpkgs.nixlore.dev>
In-Reply-To: <643@nixpkgs.nixlore.dev>
References: <643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/643/commits/f36e31a154c1135b02dc43064317b521ee442e57
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/unison/default.nix            | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
index 35dd2d2a7d02..fc8d2e5743a6 100644
--- a/pkgs/applications/networking/sync/unison/default.nix
+++ b/pkgs/applications/networking/sync/unison/default.nix
@@ -1,5 +1,6 @@
-{stdenv, fetchurl, ocaml, lablgtk, fontschumachermisc, xset, makeWrapper, ncurses
-, enableX11 ? true}:
+{ stdenv, fetchurl, ocaml, lablgtk, fontschumachermisc, xset, makeWrapper
+, ncurses, which
+, enableX11 ? true }:
 
 stdenv.mkDerivation (rec {
 
@@ -9,13 +10,19 @@ stdenv.mkDerivation (rec {
     sha256 = "17fd2bg5jxwbib87j6j2bjpwdm66whqm1fq46v70hfby79j00vkf";
   };
 
-  buildInputs = [ ocaml makeWrapper ncurses ];
+  buildInputs = [ ocaml makeWrapper ncurses which ];
+
+  # for some reason, we need xcodebuild to compile on darwin
+  preConfigure = ( if stdenv.isDarwin then ''
+    PATH="$PATH:/usr/bin"
+  '' else "" );
 
   preBuild = if enableX11 then ''
+    sed -i s/ETAGS=etags/ETAGS=ls/ Makefile # we don't care about etags, they're dumb
     sed -i "s|\(OCAMLOPT=.*\)$|\1 -I $(echo "${lablgtk}"/lib/ocaml/*/site-lib/lablgtk2)|" Makefile.OCaml
   '' else "";
 
-  makeFlags = "INSTALLDIR=$(out)/bin/" + (if enableX11 then " UISTYLE=gtk2" else "")
+  makeFlags = "INSTALLDIR=$(out)/bin/" + (if enableX11 then " UISTYLE=gtk2" else " UISTYLE=text")
     + (if ! ocaml.nativeCompilers then " NATIVE=false" else "");
 
   preInstall = "mkdir -p $out/bin";
