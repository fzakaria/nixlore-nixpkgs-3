From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/41] preHook<X> became prehook<X>, when rebasing i merged this wrong
Date: Tue, 26 May 2015 10:35:35 +0000
Message-ID: <8003.patch.108a79bb3465@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/108a79bb3465e690bc905dd4be2488f59d4199b2
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/native/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 4617ce53ccea..40984453c60a 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -13,7 +13,7 @@ rec {
     ["/" "/usr" "/usr/local"];
 
 
-  preHookBase = ''
+  prehookBase = ''
     # Disable purity tests; it's allowed (even needed) to link to
     # libraries outside the Nix store (like the C library).
     export NIX_ENFORCE_PURITY=
@@ -29,8 +29,8 @@ rec {
     shopt -s expand_aliases
   '';
 
-  preHookOpenBSD = ''
-    ${preHookBase}
+  prehookOpenBSD = ''
+    ${prehookBase}
 
     alias make=gmake
     alias grep=ggrep
@@ -43,8 +43,8 @@ rec {
     shopt -s expand_aliases
   '';
 
-  preHookNetBSD = ''
-    ${preHookBase}
+  prehookNetBSD = ''
+    ${prehookBase}
 
     alias make=gmake
     alias sed=gsed
@@ -54,8 +54,8 @@ rec {
   '';
 
   # Only used to build stdenvCygwin, check cygwin/default.nix.
-  preHookCygwin = ''
-    ${preHookBase}
+  prehookCygwin = ''
+    ${prehookBase}
 
     shopt -s expand_aliases
 
@@ -83,8 +83,8 @@ rec {
         if system == "x86_64-freebsd" then prehookFreeBSD else
         if system == "i686-openbsd" then prehookOpenBSD else
         if system == "i686-netbsd" then prehookNetBSD else
-        if system == "i686-cygwin" then preHookCygwin else
-        if system == "x86_64-cygwin" then preHookCygwin else
+        if system == "i686-cygwin" then prehookCygwin else
+        if system == "x86_64-cygwin" then prehookCygwin else
         prehookBase;
 
       extraBuildInputs =
