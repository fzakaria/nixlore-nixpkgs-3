From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] neovim: Add libtermkey fork from neovim project
Date: Sat, 23 May 2015 18:17:33 +0000
Message-ID: <7956.patch.a87574cff4f9@nixpkgs.nixlore.dev>
In-Reply-To: <7956@nixpkgs.nixlore.dev>
References: <7956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7956/commits/a87574cff4f95c217b39b181eaa4196e74652361
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 25 ++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index c2116aa4157e..6a8d4f635a4c 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -57,6 +57,31 @@ stdenv.mkDerivation rec {
     };
   };
 
+  libtermkey = stdenv.mkDerivation rec {
+    version = "latest";
+    name = "libtermkey-${version}";
+
+    src = fetchgit {
+      url = "https://github.com/neovim/libtermkey";
+      rev = "8c0cb7108cc63218ea19aa898968eede19e19603";
+      sha256 = "216cf8ed79f8528d747349de2de080a6e3bb69a96b0bcd54b53badd36779401a";
+    };
+
+    buildInputs = [ libtool ncurses ];
+
+    installPhase = ''
+      make install PREFIX=$out
+    '';
+
+    meta = with stdenv.lib; {
+      description = "neovim fork of libtermkey";
+      homepage = https://github.com/neovim/libtermkey;
+      maintainers = [ maintainers.matthiasbeyer ];
+      license = licenses.mit;
+      platforms = platforms.all;
+    };
+  };
+
   enableParallelBuilding = true;
 
   buildInputs = [
