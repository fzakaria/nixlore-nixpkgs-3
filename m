From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texlive-{core,extra}: remove docs and sources
Date: Tue, 28 Jul 2015 16:51:29 +0000
Message-ID: <9029.patch.3533880a3172@nixpkgs.nixlore.dev>
In-Reply-To: <9029@nixpkgs.nixlore.dev>
References: <9029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9029/commits/3533880a31720ce9e075dcbd0211e215cc112bf9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documentation of packages and sources to build stuff don't seem to be
needed in typical use cases, and they took quite some space, going from:
    1.6G    /nix/store/jj5inbfzzvm8sz278vk6izlqxym718i0-texlive-core-2014
    2.0G    /nix/store/b2b67jphwkhnmcl7vsqpczsnh9zcbr7p-texlive-extra-2014
    3.5G    total
to:
    926M    /nix/store/fg3sq8py57za1l5gqcyds9zi8as3yy5l-texlive-core-2014
    818M    /nix/store/cy067520l5b5bl2v1yfwfmwkbr5kzh52-texlive-extra-2014
    1.8G    total

I tested building asymptote, eprover, and some LaTeX and LyX stuff of mine.
---
 pkgs/tools/typesetting/tex/texlive/default.nix | 9 +++++++--
 pkgs/tools/typesetting/tex/texlive/extra.nix   | 4 +++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 3acfffafde22..978319d1d6fa 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -18,7 +18,7 @@ rec {
     sha256 = "1ydz5m1v40n34g1l31r3vqg74rbr01x2f80drhz4igh21fm7zzpa";
   };
 
-  passthru = { inherit texmfSrc langTexmfSrc; };
+  passthru = { inherit texmfSrc langTexmfSrc doCleanInstall; };
 
   setupHook = ./setup-hook.sh;
 
@@ -138,7 +138,12 @@ rec {
       "--disable-dvisvgm"
     ];
 
-  phaseNames = [ "addInputs" "doMainBuild" "doMakeInstall" "doPostInstall" ];
+  phaseNames = [ "addInputs" "doMainBuild" "doMakeInstall" "doPostInstall" "doCleanInstall" ];
+
+  # remove docs and sources of packages
+  doCleanInstall = fullDepEntry ''
+    rm -rf "$out"/share/texmf-dist/{doc,source}
+  '' [];
 
   name = "texlive-core-2014";
 
diff --git a/pkgs/tools/typesetting/tex/texlive/extra.nix b/pkgs/tools/typesetting/tex/texlive/extra.nix
index 59c3389d750b..7c6e3775be16 100644
--- a/pkgs/tools/typesetting/tex/texlive/extra.nix
+++ b/pkgs/tools/typesetting/tex/texlive/extra.nix
@@ -9,13 +9,15 @@ rec {
   };
 
   buildInputs = [texLive xz];
-  phaseNames = ["doCopy"];
+  phaseNames = ["doCopy" "doCleanInstall"];
   doCopy = fullDepEntry (''
     mkdir -p $out/share
     cp -r texmf* $out/
     ln -s $out/texmf* $out/share
   '') ["minInit" "doUnpack" "defEnsureDir" "addInputs"];
 
+  inherit (texLive) doCleanInstall;
+
   meta = {
     description = "Extra components for TeXLive";
     maintainers = [ args.lib.maintainers.raskin args.lib.maintainers.jwiegley ];
