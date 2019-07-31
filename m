From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: enable `__structuredAttrs` in `stdenv.mkDerivation`
Date: Wed, 31 Jul 2019 19:03:37 +0000
Message-ID: <65686.patch.e9516da0ed0a@nixpkgs.nixlore.dev>
In-Reply-To: <65686@nixpkgs.nixlore.dev>
References: <65686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65686/commits/e9516da0ed0ad2ba2fd0fa60527865e7f8b08e12
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an attempt at adding support for `__structuredAttrs`.
---
 pkgs/stdenv/generic/builder.sh                                 | 2 ++
 pkgs/stdenv/generic/default-builder.sh                         | 1 +
 pkgs/stdenv/generic/default.nix                                | 1 +
 pkgs/stdenv/generic/make-derivation.nix                        | 1 +
 pkgs/stdenv/linux/bootstrap-tools/default.nix                  | 3 ++-
 .../linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh    | 1 +
 pkgs/stdenv/linux/make-bootstrap-tools.nix                     | 1 +
 7 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
index 79bf21ab4730..7c1adc96d786 100644
--- a/pkgs/stdenv/generic/builder.sh
+++ b/pkgs/stdenv/generic/builder.sh
@@ -1,3 +1,5 @@
+source .attrs.sh
+
 export PATH=
 for i in $initialPath; do
     if [ "$i" = / ]; then i=; fi
diff --git a/pkgs/stdenv/generic/default-builder.sh b/pkgs/stdenv/generic/default-builder.sh
index 273fc55c7552..9c50911ee4aa 100644
--- a/pkgs/stdenv/generic/default-builder.sh
+++ b/pkgs/stdenv/generic/default-builder.sh
@@ -1,2 +1,3 @@
+source .attrs.sh
 source $stdenv/setup
 genericBuild
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 1ef2ab52029b..cce5976e756f 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -79,6 +79,7 @@ let
       builder = shell;
 
       args = ["-e" ./builder.sh];
+      __structuredAttrs = true;
 
       setup = setupScript;
 
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index be79e7626c55..1f6a11f494b8 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -199,6 +199,7 @@ in rec {
           builder = attrs.realBuilder or stdenv.shell;
           args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
           inherit stdenv;
+          __structuredAttrs = true;
 
           # The `system` attribute of a derivation has special meaning to Nix.
           # Derivations set it to choose what sort of machine could be used to
diff --git a/pkgs/stdenv/linux/bootstrap-tools/default.nix b/pkgs/stdenv/linux/bootstrap-tools/default.nix
index 6118585d545f..fc39bedade2b 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/default.nix
+++ b/pkgs/stdenv/linux/bootstrap-tools/default.nix
@@ -3,11 +3,12 @@
 derivation {
   name = "bootstrap-tools";
 
-  builder = bootstrapFiles.busybox;
+  builder = "${bootstrapFiles.busybox}";
 
   args = [ "ash" "-e" ./scripts/unpack-bootstrap-tools.sh ];
 
   tarball = bootstrapFiles.bootstrapTools;
+#   __structuredAttrs = true;
 
   inherit system;
 
diff --git a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
index 64583f80fa8f..7506d7c26bb2 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
+++ b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
@@ -1,5 +1,6 @@
 # Unpack the bootstrap tools tarball.
 echo Unpacking the bootstrap tools...
+# . ./.attrs.sh
 $builder mkdir $out
 < $tarball $builder unxz | $builder tar x -C $out
 
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 8d513625df21..b41b4faa11c5 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -217,6 +217,7 @@ in with pkgs; rec {
     inherit (stdenv.hostPlatform) system; # We cannot "cross test"
     builder = bootstrapFiles.busybox;
     args = [ "ash" "-e" "-c" "eval \"$buildCommand\"" ];
+    __structuredAttrs = true;
 
     buildCommand = ''
       export PATH=${bootstrapTools}/bin
