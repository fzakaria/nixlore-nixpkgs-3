From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] texLive*: preferLocalBuilding and reduce dependencies
Date: Tue, 28 Jul 2015 16:51:30 +0000
Message-ID: <9029.patch.4acabc11cc0a@nixpkgs.nixlore.dev>
In-Reply-To: <9029@nixpkgs.nixlore.dev>
References: <9029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9029/commits/4acabc11cc0aeb218b1738d5401b897f53636de1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unpack-only derivations need not be blocked by texLive
and they shouldn't be built remotely.
---
 pkgs/tools/typesetting/tex/texlive/beamer.nix         | 2 ++
 pkgs/tools/typesetting/tex/texlive/cm-super.nix       | 3 ++-
 pkgs/tools/typesetting/tex/texlive/context.nix        | 3 ++-
 pkgs/tools/typesetting/tex/texlive/extra.nix          | 4 +++-
 pkgs/tools/typesetting/tex/texlive/moderncv.nix       | 4 +++-
 pkgs/tools/typesetting/tex/texlive/moderntimeline.nix | 4 +++-
 pkgs/tools/typesetting/tex/texlive/xcolor.nix         | 3 ++-
 7 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/beamer.nix b/pkgs/tools/typesetting/tex/texlive/beamer.nix
index f19d185572d3..dcdae60b86a1 100644
--- a/pkgs/tools/typesetting/tex/texlive/beamer.nix
+++ b/pkgs/tools/typesetting/tex/texlive/beamer.nix
@@ -18,6 +18,8 @@ rec {
     ln -s $out/texmf* $out/share/
   '') ["minInit" "doUnpack" "defEnsureDir" "addInputs"];
 
+  preferLocalBuild = true;
+
   meta = {
     description = "Extra components for TeXLive: beamer class";
     maintainers = [ stdenv.lib.maintainers.mornfall stdenv.lib.maintainers.jwiegley ];
diff --git a/pkgs/tools/typesetting/tex/texlive/cm-super.nix b/pkgs/tools/typesetting/tex/texlive/cm-super.nix
index 066796ed39c9..e8b5cb0306eb 100644
--- a/pkgs/tools/typesetting/tex/texlive/cm-super.nix
+++ b/pkgs/tools/typesetting/tex/texlive/cm-super.nix
@@ -23,7 +23,8 @@ rec {
 
     ln -s $out/texmf* $out/share/
   '') ["minInit" "doUnpack" "defEnsureDir" "addInputs"];
-  buildInputs = [texLive];
+
+  preferLocalBuild = true;
 
   meta = {
     description = "Extra components for TeXLive: CM-Super fonts";
diff --git a/pkgs/tools/typesetting/tex/texlive/context.nix b/pkgs/tools/typesetting/tex/texlive/context.nix
index 22e0991b5cc1..6d69e6c6e583 100644
--- a/pkgs/tools/typesetting/tex/texlive/context.nix
+++ b/pkgs/tools/typesetting/tex/texlive/context.nix
@@ -6,7 +6,6 @@ rec {
     sha256 = "1d744xrsjyl52x2xbh87k5ad826mzz8yqmhdznrmqrhk3qpjkzic";
   };
 
-  buildInputs = [texLive];
   phaseNames = ["doCopy"];
   doCopy = fullDepEntry (''
     mkdir -p $out/share/
@@ -17,6 +16,8 @@ rec {
     ln -s $out/texmf* $out/share/
   '') ["minInit" "doUnpack" "defEnsureDir" "addInputs"];
 
+  preferLocalBuild = true;
+
   meta = {
     description = "ConTEXt TeX wrapper";
   };
diff --git a/pkgs/tools/typesetting/tex/texlive/extra.nix b/pkgs/tools/typesetting/tex/texlive/extra.nix
index 7c6e3775be16..bff855b53868 100644
--- a/pkgs/tools/typesetting/tex/texlive/extra.nix
+++ b/pkgs/tools/typesetting/tex/texlive/extra.nix
@@ -8,7 +8,7 @@ rec {
     sha256 = "190p5v6madcgkxjmfal0pcylfz88zi6yaixky0vrcz1kbvxqlcb9";
   };
 
-  buildInputs = [texLive xz];
+  buildInputs = [xz];
   phaseNames = ["doCopy" "doCleanInstall"];
   doCopy = fullDepEntry (''
     mkdir -p $out/share
@@ -18,6 +18,8 @@ rec {
 
   inherit (texLive) doCleanInstall;
 
+  preferLocalBuild = true;
+
   meta = {
     description = "Extra components for TeXLive";
     maintainers = [ args.lib.maintainers.raskin args.lib.maintainers.jwiegley ];
diff --git a/pkgs/tools/typesetting/tex/texlive/moderncv.nix b/pkgs/tools/typesetting/tex/texlive/moderncv.nix
index f4db43f21f2b..fbb138e848ed 100644
--- a/pkgs/tools/typesetting/tex/texlive/moderncv.nix
+++ b/pkgs/tools/typesetting/tex/texlive/moderncv.nix
@@ -7,7 +7,7 @@ rec {
     sha256 = "0k26s0z8hmw3h09vnpndim7gigwh8q6n9nbbihb5qbrw5qg2yqck";
   };
 
-  buildInputs = [texLive unzip];
+  buildInputs = [unzip];
   phaseNames = ["doCopy"];
   doCopy = fullDepEntry (''
     mkdir -p $out/texmf-dist/tex/latex/moderncv $out/texmf-dist/doc $out/share
@@ -16,6 +16,8 @@ rec {
     ln -s $out/texmf* $out/share/
   '') ["minInit" "addInputs" "doUnpack" "defEnsureDir"];
 
+  preferLocalBuild = true;
+
   meta = {
     description = "the moderncv class for TeXLive";
     maintainers = [ args.lib.maintainers.simons ];
diff --git a/pkgs/tools/typesetting/tex/texlive/moderntimeline.nix b/pkgs/tools/typesetting/tex/texlive/moderntimeline.nix
index 6cf9ac3e5ce4..f6ba4371b662 100644
--- a/pkgs/tools/typesetting/tex/texlive/moderntimeline.nix
+++ b/pkgs/tools/typesetting/tex/texlive/moderntimeline.nix
@@ -10,7 +10,7 @@ rec {
     sha256 = "0y2m0qd0izrfjcwrmf3nvzkqmrhkdhzbv29s4c0knksdnfgcchc8";
   };
 
-  buildInputs = [texLive unzip];
+  buildInputs = [unzip];
   phaseNames = ["doCopy"];
   doCopy = fullDepEntry (''
     mkdir -p $out/texmf-dist/tex/latex/moderntimeline $out/texmf-dist/doc/moderntimeline $out/share
@@ -19,6 +19,8 @@ rec {
     ln -s $out/texmf* $out/share/
   '') ["minInit" "addInputs" "doUnpack" "defEnsureDir"];
 
+  preferLocalBuild = true;
+
   meta = {
     description = "the moderntimeline extensions for moderncv";
     maintainers = [ args.lib.maintainers.simons ];
diff --git a/pkgs/tools/typesetting/tex/texlive/xcolor.nix b/pkgs/tools/typesetting/tex/texlive/xcolor.nix
index 892734afe461..d205a6defdf3 100644
--- a/pkgs/tools/typesetting/tex/texlive/xcolor.nix
+++ b/pkgs/tools/typesetting/tex/texlive/xcolor.nix
@@ -6,7 +6,6 @@ rec {
     sha256 = "0z78xfn5iq5ncg82sd6v2qrxs8p9hs3m4agaz90p4db5dvk2w0mn";
   };
 
-  buildInputs = [texLive];
   phaseNames = ["doCopy"];
   doCopy = fullDepEntry (''
     export HOME=$PWD
@@ -31,6 +30,8 @@ rec {
     ln -s $out/texmf* $out/share/
   '') ["minInit" "doUnpack" "defEnsureDir" "addInputs"];
 
+  preferLocalBuild = true;
+
   meta = {
     description = "Extra components for TeXLive: LaTeX color support";
   };
