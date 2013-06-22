From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/47] Use dash-notation instead of camelCase in emacsPackages.otherPackages.
Date: Sat, 22 Jun 2013 00:05:11 +0000
Message-ID: <664.patch.10bed918eb01@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/10bed918eb01d7fc6b7283eefa0e1152d20c0086
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package.el's convention is haskell-mode, not haskellMode. Rename the
'manually' managed packages in Nix so we don't have duplicates in case
a package is in package.el and in `otherPackages' (in which case the
newer version will be picked automatically).

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/top-level/emacs-packages.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index d8d50a4884b0..1993e1805d55 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -37,23 +37,23 @@ in rec {
   # Legacy emacs packages, not yet built via package.el or newer
   # version
   otherPackages = {
-    autoComplete = callPackage ../applications/editors/emacs-modes/auto-complete { };
+    auto-complete = callPackage ../applications/editors/emacs-modes/auto-complete { };
     bbdb = callPackage ../applications/editors/emacs-modes/bbdb { texinfo = pkgs.texinfo5; };
     cedet = callPackage ../applications/editors/emacs-modes/cedet { python = pkgs.python; };
     calfw = callPackage ../applications/editors/emacs-modes/calfw { };
     coffee = callPackage ../applications/editors/emacs-modes/coffee { };
-    colorTheme = callPackage ../applications/editors/emacs-modes/color-theme { };
+    color-theme = callPackage ../applications/editors/emacs-modes/color-theme { };
     cua = callPackage ../applications/editors/emacs-modes/cua { };
     # ecb = callPackage ../applications/editors/emacs-modes/ecb { };
     jabber = callPackage ../applications/editors/emacs-modes/jabber { };
     emacsClangCompleteAsync = callPackage ../applications/editors/emacs-modes/emacs-clang-complete-async { };
     emacsSessionManagement = callPackage ../applications/editors/emacs-modes/session-management-for-emacs { };
-    emacsw3m = callPackage ../applications/editors/emacs-modes/emacs-w3m { texinfo = pkgs.texinfo5; };
+    emacs-w3m = callPackage ../applications/editors/emacs-modes/emacs-w3m { texinfo = pkgs.texinfo5; };
     emms = callPackage ../applications/editors/emacs-modes/emms { texinfo = pkgs.texinfo5; };
     ess = callPackage ../applications/editors/emacs-modes/ess { };
-    flymakeCursor = callPackage ../applications/editors/emacs-modes/flymake-cursor { };
+    flymake-cursor = callPackage ../applications/editors/emacs-modes/flymake-cursor { };
     gh = callPackage ../applications/editors/emacs-modes/gh { };
-    graphvizDot = callPackage ../applications/editors/emacs-modes/graphviz-dot { };
+    graphviz-dot-mode = callPackage ../applications/editors/emacs-modes/graphviz-dot { };
     gist = callPackage ../applications/editors/emacs-modes/gist { };
     jade = callPackage ../applications/editors/emacs-modes/jade { };
     jdee = callPackage ../applications/editors/emacs-modes/jdee {
@@ -61,32 +61,32 @@ in rec {
     };
     js2 = callPackage ../applications/editors/emacs-modes/js2 { };
     stratego = callPackage ../applications/editors/emacs-modes/stratego { };
-    haskellMode = callPackage ../applications/editors/emacs-modes/haskell { };
+    haskell-mode = callPackage ../applications/editors/emacs-modes/haskell { };
     ocamlMode = callPackage ../applications/editors/emacs-modes/ocaml { };
-    tuaregMode = callPackage ../applications/editors/emacs-modes/tuareg { };
+    tuareg = callPackage ../applications/editors/emacs-modes/tuareg { };
     hol_light_mode = callPackage ../applications/editors/emacs-modes/hol_light { };
     htmlize = callPackage ../applications/editors/emacs-modes/htmlize { };
     logito = callPackage ../applications/editors/emacs-modes/logito { };
-    loremIpsum = callPackage ../applications/editors/emacs-modes/lorem-ipsum { };
+    lorem-ipsum = callPackage ../applications/editors/emacs-modes/lorem-ipsum { };
     magit = callPackage ../applications/editors/emacs-modes/magit { texinfo = pkgs.texinfo5; };
     maudeMode = callPackage ../applications/editors/emacs-modes/maude { };
     notmuch = callPackage ../applications/networking/mailreaders/notmuch { };
     org = (callPackage ../applications/editors/emacs-modes/org { texinfo = pkgs.texinfo5; });
     org2blog = callPackage ../applications/editors/emacs-modes/org2blog { };
     pcache = callPackage ../applications/editors/emacs-modes/pcache { };
-    phpMode = callPackage ../applications/editors/emacs-modes/php { };
-    prologMode = callPackage ../applications/editors/emacs-modes/prolog { };
+    php-mode = callPackage ../applications/editors/emacs-modes/php { };
+    prolog = callPackage ../applications/editors/emacs-modes/prolog { };
     proofgeneral = callPackage ../applications/editors/emacs-modes/proofgeneral {
       texLive = pkgs.texLiveAggregationFun {
         paths = [ pkgs.texLive pkgs.texLiveCMSuper ];
       };
     };
     quack = callPackage ../applications/editors/emacs-modes/quack { };
-    rectMark = callPackage ../applications/editors/emacs-modes/rect-mark { };
+    rect-mark = callPackage ../applications/editors/emacs-modes/rect-mark { };
     remember = callPackage ../applications/editors/emacs-modes/remember { };
     rudel = callPackage ../applications/editors/emacs-modes/rudel { };
-    scalaMode = callPackage ../applications/editors/emacs-modes/scala-mode { };
+    scala-mode = callPackage ../applications/editors/emacs-modes/scala-mode { };
     sunriseCommander = callPackage ../applications/editors/emacs-modes/sunrise-commander { };
-    xmlRpc = callPackage ../applications/editors/emacs-modes/xml-rpc { };
+    xml-rpc = callPackage ../applications/editors/emacs-modes/xml-rpc { };
   };
 }
