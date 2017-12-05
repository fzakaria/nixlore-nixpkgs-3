From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parcellite: wrap to add runtime deps
Date: Tue, 05 Dec 2017 22:40:47 +0000
Message-ID: <32360.patch.9064f7ef1861@nixpkgs.nixlore.dev>
In-Reply-To: <32360@nixpkgs.nixlore.dev>
References: <32360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32360/commits/9064f7ef18612898f34647baa1e7199b1f3efdb3
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

parcellite depends on ability to shell out to `which` and `xdotool` to perform
some of its functions. This ensures that these programs are present in the PATH
when program is being run.
---
 pkgs/tools/misc/parcellite/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/parcellite/default.nix b/pkgs/tools/misc/parcellite/default.nix
index 0865044eac63..18c0bb67679b 100644
--- a/pkgs/tools/misc/parcellite/default.nix
+++ b/pkgs/tools/misc/parcellite/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchFromGitHub, autoreconfHook
-, gtk2, intltool, pkgconfig }:
+{ stdenv, fetchFromGitHub, autoreconfHook, makeWrapper
+, gtk2, intltool, pkgconfig, which, xdotool }:
 
 stdenv.mkDerivation rec {
   name = "parcellite-${version}";
@@ -12,9 +12,15 @@ stdenv.mkDerivation rec {
     sha256 = "19q4x6x984s6gxk1wpzaxawgvly5vnihivrhmja2kcxhzqrnfhiy";
   };
 
-  nativeBuildInputs = [ autoreconfHook intltool pkgconfig ];
+  nativeBuildInputs = [ autoreconfHook intltool pkgconfig makeWrapper ];
   buildInputs = [ gtk2 ];
 
+  postInstall = ''
+    wrapProgram $out/bin/parcellite \
+      --prefix PATH : "${which}/bin" \
+      --prefix PATH : "${xdotool}/bin"
+  '';
+
   meta = with stdenv.lib; {
     description = "Lightweight GTK+ clipboard manager";
     homepage = https://github.com/rickyrockrat/parcellite;
