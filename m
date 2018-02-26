From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] x11idle: switch to fetching by URL, git doesn't seem to work
Date: Mon, 26 Feb 2018 15:50:09 +0000
Message-ID: <35676.patch.87cce03d91fd@nixpkgs.nixlore.dev>
In-Reply-To: <35676@nixpkgs.nixlore.dev>
References: <35676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35676/commits/87cce03d91fdc5ae8d8da1e307b80f2ecda89893
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/x11idle/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
index 94ad470cb38c..d35400b18164 100644
--- a/pkgs/tools/misc/x11idle/default.nix
+++ b/pkgs/tools/misc/x11idle/default.nix
@@ -1,15 +1,13 @@
-{ stdenv, xlibs, fetchgit, libXScrnSaver, libX11 }:
+{ stdenv, xlibs, fetchurl, libXScrnSaver, libX11 }:
 
 stdenv.mkDerivation rec {
 
-  version = "9.1.9";
+  version = "9.1.13";
   name = "x11idle-org-${version}";
 
-  src = fetchgit {
-    url = "https://code.orgmode.org/bzg/org-mode.git";
-    rev = "release-${version}";
-    sha256 = "0wly0nyd8qmchrjfx9079iipav8784kszagp5j3z06b9768cp8jr";
-    fetchSubmodules = true;
+  src = fetchurl {
+    url = "https://code.orgmode.org/bzg/org-mode/raw/release_${version}/contrib/scripts/x11idle.c";
+    sha256 = "0fc5g57xd6bmghyl214gcff0ni3idv33i3gkr339kgn1mdjljv5g";
   };
 
   buildInputs = [ libXScrnSaver libX11 ];
@@ -18,7 +16,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    gcc -lXss -lX11 $src/contrib/scripts/x11idle.c -o $out/bin/x11idle
+    gcc -lXss -lX11 $src -o $out/bin/x11idle
   '';
 
   meta = with stdenv.lib; {
