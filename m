From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: Allow overriding the derivation of neovim even through the configuration wrapper
Date: Sun, 02 Jul 2017 17:50:20 +0000
Message-ID: <27056.patch.1eec22bfa78a@nixpkgs.nixlore.dev>
In-Reply-To: <27056@nixpkgs.nixlore.dev>
References: <27056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27056/commits/1eec22bfa78a6f1609b89eae8c395ebb1de873cb
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 40 +++++++++++---------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index ca915b3e6d1b..348d009d6e01 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -168,20 +168,26 @@ let
     };
   };
 
-in if (vimAlias == false && configure == null) then neovim else stdenv.mkDerivation {
-  name = "neovim-${neovim.version}-configured";
-  inherit (neovim) version meta;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildCommand = ''
-    mkdir -p $out/bin
-    for item in ${neovim}/bin/*; do
-      ln -s $item $out/bin/
-    done
-  '' + optionalString vimAlias ''
-    ln -s $out/bin/nvim $out/bin/vim
-  '' + optionalString (configure != null) ''
-    wrapProgram $out/bin/nvim --add-flags "-u ${vimUtils.vimrcFile configure}"
-  '';
-}
+  wrapNeovim = neovim: stdenv.mkDerivation {
+    name = "neovim-${neovim.version}-configured";
+    inherit (neovim) version meta;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    buildCommand = ''
+      mkdir -p $out/bin
+      for item in ${neovim}/bin/*; do
+        ln -s $item $out/bin/
+      done
+    '' + optionalString vimAlias ''
+      ln -s $out/bin/nvim $out/bin/vim
+    '' + optionalString (configure != null) ''
+      wrapProgram $out/bin/nvim --add-flags "-u ${vimUtils.vimrcFile configure}"
+    '';
+
+    passthru = {
+      overrideAttrs = attrs: (wrapNeovim (neovim.overrideAttrs attrs));
+    };
+  };
+
+in if (vimAlias == false && configure == null) then neovim else wrapNeovim neovim
