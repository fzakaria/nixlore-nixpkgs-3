From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] monoDllFixer: fix build
Date: Sun, 27 Oct 2019 10:49:50 +0000
Message-ID: <72074.patch.2b3e68c84fac@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/2b3e68c84fac984313c19b730158348424cedde2
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/mono-dll-fixer/builder.sh   |  4 ----
 pkgs/build-support/mono-dll-fixer/default.nix  | 15 +++++++++++----
 pkgs/build-support/mono-dll-fixer/dll-fixer.pl |  2 +-
 3 files changed, 12 insertions(+), 9 deletions(-)
 delete mode 100644 pkgs/build-support/mono-dll-fixer/builder.sh

diff --git a/pkgs/build-support/mono-dll-fixer/builder.sh b/pkgs/build-support/mono-dll-fixer/builder.sh
deleted file mode 100644
index 67abc465a9bd..000000000000
--- a/pkgs/build-support/mono-dll-fixer/builder.sh
+++ /dev/null
@@ -1,4 +0,0 @@
-source $stdenv/setup
-
-substitute $dllFixer $out --subst-var-by perl $perl/bin/perl
-chmod +x $out
diff --git a/pkgs/build-support/mono-dll-fixer/default.nix b/pkgs/build-support/mono-dll-fixer/default.nix
index 8f7d1e795d79..7fbf4b10f18b 100644
--- a/pkgs/build-support/mono-dll-fixer/default.nix
+++ b/pkgs/build-support/mono-dll-fixer/default.nix
@@ -1,8 +1,15 @@
-{stdenv, perl}:
+{ stdenv, perl }:
 
 stdenv.mkDerivation {
   name = "mono-dll-fixer";
-  builder = ./builder.sh;
-  dllFixer = ./dll-fixer.pl;
-  inherit perl;
+
+  src = ./dll-fixer.pl;
+  dontUnpack = true;
+
+  buildInputs = [ perl ];
+
+  installPhase = ''
+    cp $src $out
+    chmod +x $out
+  '';
 }
diff --git a/pkgs/build-support/mono-dll-fixer/dll-fixer.pl b/pkgs/build-support/mono-dll-fixer/dll-fixer.pl
index 4a8b468692f0..58162512ac0d 100644
--- a/pkgs/build-support/mono-dll-fixer/dll-fixer.pl
+++ b/pkgs/build-support/mono-dll-fixer/dll-fixer.pl
@@ -1,4 +1,4 @@
-#! @perl@ -w
+#!/usr/bin/perl -w
 
 use strict;
 
