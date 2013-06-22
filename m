From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/47] Backport changes to emacs-modes from cbf48a8c.
Date: Sat, 22 Jun 2013 00:05:10 +0000
Message-ID: <664.patch.193ed8e9b708@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/193ed8e9b7088d3722ebfb13ab8f998d6d348162
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit updates some Emacs packages to texinfo5.

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/top-level/emacs-packages.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 5bf9478d6160..d8d50a4884b0 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -38,10 +38,8 @@ in rec {
   # version
   otherPackages = {
     autoComplete = callPackage ../applications/editors/emacs-modes/auto-complete { };
-    bbdb = callPackage ../applications/editors/emacs-modes/bbdb { };
-    cedet = callPackage ../applications/editors/emacs-modes/cedet {
-      python = pkgs.python;
-    };
+    bbdb = callPackage ../applications/editors/emacs-modes/bbdb { texinfo = pkgs.texinfo5; };
+    cedet = callPackage ../applications/editors/emacs-modes/cedet { python = pkgs.python; };
     calfw = callPackage ../applications/editors/emacs-modes/calfw { };
     coffee = callPackage ../applications/editors/emacs-modes/coffee { };
     colorTheme = callPackage ../applications/editors/emacs-modes/color-theme { };
@@ -50,8 +48,8 @@ in rec {
     jabber = callPackage ../applications/editors/emacs-modes/jabber { };
     emacsClangCompleteAsync = callPackage ../applications/editors/emacs-modes/emacs-clang-complete-async { };
     emacsSessionManagement = callPackage ../applications/editors/emacs-modes/session-management-for-emacs { };
-    emacsw3m = callPackage ../applications/editors/emacs-modes/emacs-w3m { };
-    emms = callPackage ../applications/editors/emacs-modes/emms { };
+    emacsw3m = callPackage ../applications/editors/emacs-modes/emacs-w3m { texinfo = pkgs.texinfo5; };
+    emms = callPackage ../applications/editors/emacs-modes/emms { texinfo = pkgs.texinfo5; };
     ess = callPackage ../applications/editors/emacs-modes/ess { };
     flymakeCursor = callPackage ../applications/editors/emacs-modes/flymake-cursor { };
     gh = callPackage ../applications/editors/emacs-modes/gh { };
@@ -70,10 +68,10 @@ in rec {
     htmlize = callPackage ../applications/editors/emacs-modes/htmlize { };
     logito = callPackage ../applications/editors/emacs-modes/logito { };
     loremIpsum = callPackage ../applications/editors/emacs-modes/lorem-ipsum { };
-    magit = callPackage ../applications/editors/emacs-modes/magit { };
+    magit = callPackage ../applications/editors/emacs-modes/magit { texinfo = pkgs.texinfo5; };
     maudeMode = callPackage ../applications/editors/emacs-modes/maude { };
     notmuch = callPackage ../applications/networking/mailreaders/notmuch { };
-    org = (callPackage ../applications/editors/emacs-modes/org { });
+    org = (callPackage ../applications/editors/emacs-modes/org { texinfo = pkgs.texinfo5; });
     org2blog = callPackage ../applications/editors/emacs-modes/org2blog { };
     pcache = callPackage ../applications/editors/emacs-modes/pcache { };
     phpMode = callPackage ../applications/editors/emacs-modes/php { };
