From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] installShellFiles: fail when no paths are given
Date: Wed, 30 Dec 2026 12:30:16 +0000
Message-ID: <609411.patch.ed38bc99ac39@nixpkgs.nixlore.dev>
In-Reply-To: <609411@nixpkgs.nixlore.dev>
References: <609411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609411/commits/ed38bc99ac398fdd198917f86ba001023e095df3
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/in/installShellFiles/setup-hook.sh  | 16 ++++++++++++++--
 .../tests/install-manpage-fifo.nix               |  2 --
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
index 48b791c58e19..ed3fa3402d45 100644
--- a/pkgs/by-name/in/installShellFiles/setup-hook.sh
+++ b/pkgs/by-name/in/installShellFiles/setup-hook.sh
@@ -27,7 +27,7 @@
 #
 # installManPage --name foobar.1 <($out/bin/foobar --manpage)
 installManPage() {
-    local arg name='' continueParsing=1
+    local arg name='' continueParsing=1 installed=0
     while { arg=$1; shift; }; do
         if (( continueParsing )); then
             case "$arg" in
@@ -95,9 +95,16 @@ installManPage() {
           install -D --mode=644 --no-target-directory -- "$arg" "$outPath/$basename"
         fi
 
+        installed=1
+
         # Reset the name for the next page
         name=
     done
+
+    if (( ! installed )); then
+        nixErrorLog "${FUNCNAME[0]}: no paths given"
+        return 1
+    fi
 }
 
 # installShellCompletion [--cmd <name>] ([--bash|--fish|--nushell|--powershell|--zsh] [--name <name>] <path>)...
@@ -151,7 +158,7 @@ installManPage() {
 #
 # If any argument is `--` the remaining arguments will be treated as paths.
 installShellCompletion() {
-    local shell='' name='' cmdname='' retval=0 parseArgs=1 arg
+    local shell='' name='' cmdname='' retval=0 parseArgs=1 installed=0 arg
     while { arg=$1; shift; }; do
         # Parse arguments
         if (( parseArgs )); then
@@ -289,6 +296,7 @@ installShellCompletion() {
             nixErrorLog "${FUNCNAME[0]}: installed shell completion file \`$outPath' does not exist or has zero size"
             return 1
         fi
+        installed=1
         # Clear the per-path flags
         name=
     done
@@ -296,6 +304,10 @@ installShellCompletion() {
         nixErrorLog "${FUNCNAME[0]}: --name flag given with no path" >&2
         return 1
     fi
+    if (( ! installed && ! retval )); then
+        nixErrorLog "${FUNCNAME[0]}: no paths given"
+        return 1
+    fi
     return $retval
 }
 
diff --git a/pkgs/by-name/in/installShellFiles/tests/install-manpage-fifo.nix b/pkgs/by-name/in/installShellFiles/tests/install-manpage-fifo.nix
index b0b50ad709d6..d66128cb635a 100644
--- a/pkgs/by-name/in/installShellFiles/tests/install-manpage-fifo.nix
+++ b/pkgs/by-name/in/installShellFiles/tests/install-manpage-fifo.nix
@@ -10,8 +10,6 @@ runCommandLocal "install-shell-files--install-manpage-fifo"
     meta.platforms = lib.platforms.all;
   }
   ''
-    installManPage doc/*
-
     installManPage \
       --name foo.1 <(echo foo) \
       --name=bar.2 <(echo bar) \
