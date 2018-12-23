From: "Fernando Paredes Garcia" <fernando@develcuy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] #52728 palemoon-bin: clean-up
Date: Sun, 23 Dec 2018 16:11:17 +0000
Message-ID: <52728.patch.2ca6e458cd80@nixpkgs.nixlore.dev>
In-Reply-To: <52728@nixpkgs.nixlore.dev>
References: <52728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52728/commits/2ca6e458cd80a7a6272b7cf996fc155549204341
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/palemoon-bin/default.nix    | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/applications/networking/browsers/palemoon-bin/default.nix b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
index 7f69c09b8636..4792ea804a55 100644
--- a/pkgs/applications/networking/browsers/palemoon-bin/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
@@ -47,19 +47,6 @@ StartupNotify=true"
     chmod a+x $orig/palemoon.desktop
   '';
 
-  #preFixup = let
-  #  # we prepare our library path in the let clause to avoid it become part of the input of mkDerivation
-  #  libPath = lib.makeLibraryPath [
-  #    stdenv.cc.cc.lib  # libstdc++.so.6
-  #    freetype          # libfreetype.so.6
-  #  ];
-  #in ''
-  #  patchelf \
-  #    --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-  #    --set-rpath "${libPath}" \
-  #    $out/palemoon
-  #'';
-
   meta = with stdenv.lib; {
     description = "Goanna-based web browser";
     longDescription = ''
