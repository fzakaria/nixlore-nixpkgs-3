From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] texlive: fix with structured attrs
Date: Sun, 27 Oct 2019 10:49:08 +0000
Message-ID: <72074.patch.502513ef1c9a@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/502513ef1c9ada41a98250f3bb02cabfc5e2e445
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/bin.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 6054ea5c6e92..43ae20bd9eef 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -181,7 +181,7 @@ core = stdenv.mkDerivation rec {
   '' + cleanBrokenLinks;
 
   # needed for poppler and xpdf
-  CXXFLAGS = stdenv.lib.optionalString stdenv.cc.isClang "-std=c++14";
+  env.CXXFLAGS = stdenv.lib.optionalString stdenv.cc.isClang "-std=c++14";
 
   setupHook = ./setup-hook.sh; # TODO: maybe texmf-nix -> texmf (and all references)
   passthru = { inherit version buildInputs; };
@@ -232,7 +232,7 @@ core-big = stdenv.mkDerivation { #TODO: upmendex
         fi
 
         mkdir -p "$path" && cd "$path"
-        "../../../$path/configure" $configureFlags $extraConfig
+        "../../../$path/configure" ''${configureFlags[@]} $extraConfig
       )
     done
   '';
@@ -246,8 +246,8 @@ core-big = stdenv.mkDerivation { #TODO: upmendex
   # (uninteresting stuff remains in $out, typically duplicates from `core`)
   outputs = [ "out" "metafont" "metapost" "luatex" "xetex" ];
   postInstall = ''
-    for output in $outputs; do
-      mkdir -p "''${!output}/bin"
+    for output in ''${outputs[@]}; do
+      mkdir -p "$output/bin"
     done
 
     mv "$out/bin"/{inimf,mf,mf-nowin} "$metafont/bin/"
