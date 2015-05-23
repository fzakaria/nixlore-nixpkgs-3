From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] neovim: Add unibilium fork from neovim project
Date: Sat, 23 May 2015 18:17:34 +0000
Message-ID: <7956.patch.03543f7c387c@nixpkgs.nixlore.dev>
In-Reply-To: <7956@nixpkgs.nixlore.dev>
References: <7956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7956/commits/03543f7c387c15f20d698b828dc9623b5a7b32ee
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 24 ++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index 6a8d4f635a4c..6616564d67fc 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -82,6 +82,30 @@ stdenv.mkDerivation rec {
     };
   };
 
+  unibilium = stdenv.mkDerivation rec {
+    version = "1.1.0";
+    name = "unibilium-${version}";
+
+    src = fetchurl {
+      url = "https://github.com/neovim/unibilium/archive/v1.1.0.tar.gz";
+      sha256 = "1qdviq887977nw4iay9a0fdqqpd799zrjxb7v1s1dx3ygi1njy2y";
+    };
+
+    buildInputs = [ libtool ];
+
+    installPhase = ''
+      make install PREFIX=$out
+    '';
+
+    meta = with stdenv.lib; {
+      description = "neovim fork of unibilium";
+      homepage = https://github.com/neovim/unibilium;
+      maintainers = [ maintainers.matthiasbeyer ];
+      license = licenses.lgpl-3;
+      platforms = platforms.all;
+    };
+  };
+
   enableParallelBuilding = true;
 
   buildInputs = [
