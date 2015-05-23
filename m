From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] neovim: Add libvterm fork from neovim project
Date: Sat, 23 May 2015 18:17:32 +0000
Message-ID: <7956.patch.57abf737f29e@nixpkgs.nixlore.dev>
In-Reply-To: <7956@nixpkgs.nixlore.dev>
References: <7956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7956/commits/57abf737f29e24753d3d5451bbe296948d79d44f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 28 ++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index ea16f490d0ad..c2116aa4157e 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -1,6 +1,5 @@
 { stdenv, fetchgit, fetchurl, unzip, callPackage, ncurses, gettext, pkgconfig,
-cmake, pkgs, lpeg, lua, luajit, luaMessagePack, luabitop, libtermkey,
-libvterm, unibilium }:
+cmake, pkgs, lpeg, lua, luajit, luaMessagePack, luabitop, libtool, perl }:
 
 stdenv.mkDerivation rec {
   name = "neovim-nightly";
@@ -33,6 +32,31 @@ stdenv.mkDerivation rec {
     };
   };
 
+  libvterm = stdenv.mkDerivation rec {
+    version = "latest";
+    name = "libvterm-${version}";
+
+    src = fetchgit {
+      url = "https://github.com/neovim/libvterm";
+      rev = "20ad1396c178c72873aeeb2870bd726f847acb70";
+      sha256 = "85314aafc3d599537e363b0b9ca1254fca45c943b29fb23548de919e25395044";
+    };
+
+    buildInputs = [ libtool perl ];
+
+    installPhase = ''
+      make install PREFIX=$out
+    '';
+
+    meta = with stdenv.lib; {
+      description = "neovim fork of libvterm";
+      homepage = https://github.com/neovim/libvterm;
+      maintainers = [ maintainers.matthiasbeyer ];
+      license = licenses.mit;
+      platforms = platforms.all;
+    };
+  };
+
   enableParallelBuilding = true;
 
   buildInputs = [
