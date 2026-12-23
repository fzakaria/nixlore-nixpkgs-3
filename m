From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl,tk: 8.6.16 -> 8.6.19
Date: Wed, 23 Dec 2026 09:53:56 +0000
Message-ID: <606334.patch.67756bec9caa@nixpkgs.nixlore.dev>
In-Reply-To: <606334@nixpkgs.nixlore.dev>
References: <606334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606334/commits/67756bec9caae9d61d2c9b0618c149978795880d
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/8.6.nix | 27 ++---------------------
 pkgs/development/libraries/tk/8.6.nix     |  2 +-
 2 files changed, 3 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/8.6.nix b/pkgs/development/interpreters/tcl/8.6.nix
index acd2951503d1..5a58f8fd3ea2 100644
--- a/pkgs/development/interpreters/tcl/8.6.nix
+++ b/pkgs/development/interpreters/tcl/8.6.nix
@@ -1,7 +1,6 @@
 {
   callPackage,
   fetchurl,
-  fetchpatch,
   lib,
   stdenv,
   ...
@@ -11,38 +10,16 @@ callPackage ./generic.nix (
   args
   // rec {
     release = "8.6";
-    version = "${release}.16";
+    version = "${release}.19";
 
     # Note: when updating, the hash in pkgs/development/libraries/tk/8.6.nix must also be updated!
 
     src = fetchurl {
       url = "mirror://sourceforge/tcl/tcl${version}-src.tar.gz";
-      hash = "sha256-kcuPphdxxjwmLvtVMFm3x61nV6+lhXr2Jl5LC9wqFKU=";
+      hash = "sha256-ZnwtMwLJDZ2McoWj3nRO6K2X5yW5WbQEmg9FodemUjg=";
     };
 
     patches = [
-      # Cygwin wants the DLL in `bin` and an import library,
-      # `libtcl8.6.dll.a`, in `lib`; that is what `tclConfig.sh` describes
-      # when it says `-L${libdir} -ltcl8.6`. This branch's `unix` build
-      # system builds no import library at all, so nothing can link against
-      # Tcl. Upstream fixed that on 9.0 and never backported it.
-      #
-      # https://core.tcl-lang.org/tcl/tktview/17960b80db
-      #
-      # `decode` renames the path: 9.0 has `unix/configure.ac` where this
-      # branch still has `unix/configure.in`. The hunks themselves apply as
-      # they are. `includes` drops the rest of the check-in: the generated
-      # `unix/configure`, which `autoreconfHook` rebuilds anyway, and a
-      # `changes.md` entry that has no counterpart here.
-      (fetchpatch {
-        url = "https://github.com/tcltk/tcl/commit/1685fee268dcf1334b015840d873366a3cd8d237.patch";
-        decode = "sed -e 's|configure[.]ac|configure.in|g'";
-        includes = [
-          "unix/tcl.m4"
-          "unix/configure.in"
-        ];
-        hash = "sha256-SWZuY4NvN9z9ka+TTICbCxPZHzhV/8JYDRPI/Vhc/8o=";
-      })
       # Backport of upstream check-in `fd06472ef41e1d73`; see the patch.
       ./8.6-windows-disable-tzdata.patch
     ];
diff --git a/pkgs/development/libraries/tk/8.6.nix b/pkgs/development/libraries/tk/8.6.nix
index ca655c01ae44..b063bf601be5 100644
--- a/pkgs/development/libraries/tk/8.6.nix
+++ b/pkgs/development/libraries/tk/8.6.nix
@@ -11,7 +11,7 @@ callPackage ./generic.nix (
 
     src = fetchurl {
       url = "mirror://sourceforge/tcl/tk${tcl.version}-src.tar.gz";
-      hash = "sha256-vp+U01ddSzCZ2EvDwQ3omU3y16pAUggXPHCcxASn5f4=";
+      hash = "sha256-gZ5LYP8P83WVZz1phIqQN3UDNmcooxDsnHrw70630BM=";
     };
 
     patches = [
