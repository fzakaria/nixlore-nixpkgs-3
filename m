From: "Aria Edmonds" <aria@ar1as.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add clean-env-head patch
Date: Tue, 23 Jul 2019 12:15:54 +0000
Message-ID: <65300.patch.37f04d23aeee@nixpkgs.nixlore.dev>
In-Reply-To: <65300@nixpkgs.nixlore.dev>
References: <65300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65300/commits/37f04d23aeee46f6abe5880572c878ffee3da3c2
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/clean-env-head.patch           | 16 ++++++++++++++++
 pkgs/applications/editors/emacs/head.nix         |  2 +-
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/editors/emacs/clean-env-head.patch

diff --git a/pkgs/applications/editors/emacs/clean-env-head.patch b/pkgs/applications/editors/emacs/clean-env-head.patch
new file mode 100644
index 000000000000..2ffe8b777a00
--- /dev/null
+++ b/pkgs/applications/editors/emacs/clean-env-head.patch
@@ -0,0 +1,16 @@
+Dump temacs in an empty environment to prevent -dev paths from ending
+up in the dumped image.
+
+diff --git a/src/Makefile.in b/src/Makefile.in
+index fd05a45df5..13f529c253 100644
+--- a/src/Makefile.in
++++ b/src/Makefile.in
+@@ -570,7 +570,7 @@ emacs$(EXEEXT): temacs$(EXEEXT) \
+                 lisp.mk $(etc)/DOC $(lisp) \
+                 $(lispsource)/international/charprop.el ${charsets}
+ ifeq ($(DUMPING),unexec)
+-	LC_ALL=C $(RUN_TEMACS) -batch $(BUILD_DETAILS) -l loadup --temacs=dump
++	env -i LC_ALL=C $(RUN_TEMACS) -batch $(BUILD_DETAILS) -l loadup --temacs=dump
+   ifneq ($(PAXCTL_dumped),)
+ 	      $(PAXCTL_dumped) emacs$(EXEEXT)
+   endif
diff --git a/pkgs/applications/editors/emacs/head.nix b/pkgs/applications/editors/emacs/head.nix
index 57834bf42bee..812e7df02bb1 100644
--- a/pkgs/applications/editors/emacs/head.nix
+++ b/pkgs/applications/editors/emacs/head.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   patches = [
-    # ./clean-env.patch
+    ./clean-env-head.patch
     ./tramp-detect-wrapped-gvfsd.patch
   ];
 
