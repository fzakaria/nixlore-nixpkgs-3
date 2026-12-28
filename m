From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libiconvReal: make default on Darwin
Date: Mon, 28 Dec 2026 15:13:34 +0000
Message-ID: <608530.patch.4f824a14e51b@nixpkgs.nixlore.dev>
In-Reply-To: <608530@nixpkgs.nixlore.dev>
References: <608530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608530/commits/4f824a14e51b7941e541693c1b8b611453861db7
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin libiconv tries to be compatible with GNU libiconv, but it’s
not. Recent versions of Autoconf and gnulib include checks for issues in
Darwin’s libiconv implementation, which has effectively turned
`autoreconfHook` into `autoBreakDarwinHook` due to failing to link
libiconv. Instead of continuing to work around it, make GNU libiconv the
default. With the UTF-8-MAC patch, it should be a drop-in replacement.
---
 pkgs/stdenv/darwin/default.nix  | 8 +++-----
 pkgs/top-level/all-packages.nix | 2 --
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 5b27be4f2494..6edd2b0403eb 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -196,6 +196,7 @@ let
       ed
       expat
       flex
+      gperf
       groff
       jq
       kyua
@@ -275,6 +276,7 @@ let
     inherit (prevStage)
       bashNonInteractive
       gettext
+      libiconvReal
       libpng
       libxml2
       libxo
@@ -288,7 +290,6 @@ let
     inherit (prevStage.darwin)
       adv_cmds
       copyfile
-      libiconv
       libresolv
       libsbuf
       libutil
@@ -554,9 +555,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         # Use this stage’s CF to build CMake. It’s required but can’t be included in the stdenv.
         cmake = self.cmakeMinimal;
 
-        # Use libiconvReal with gettext to break an infinite recursion.
-        gettext = super.gettext.override { libiconv = super.libiconvReal; };
-
         # Disable grep’s tests for now due to impure locale updates in
         # macOS 15.4 breaking them in the bootstrap.
         gnugrep = super.gnugrep.overrideAttrs { doCheck = false; };
@@ -1044,6 +1042,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               ld64.out
               libedit.out
               libffi.out
+              libiconv.out
               libxml2.out
               ncurses.dev
               ncurses.man
@@ -1069,7 +1068,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
             binutils
             binutils.bintools
             libcxx
-            libiconv.out
             libresolv.out
             libsbuf.out
             libSystem
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 692fad42e43f..8426a7f8be8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5525,8 +5525,6 @@ with pkgs;
       ]
     then
       libcIconv pkgs.libc
-    else if stdenv.hostPlatform.isDarwin then
-      darwin.libiconv
     else
       libiconvReal;
 
