From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Fix: Add GHCGetPackages for backwards compatibility.
Date: Fri, 10 Oct 2014 10:20:53 +0000
Message-ID: <4455.patch.04e164516c17@nixpkgs.nixlore.dev>
In-Reply-To: <4455@nixpkgs.nixlore.dev>
References: <4455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4455/commits/04e164516c17246827e0b959a9bd0d08d15f678b
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/ghc/wrapper-new.nix | 38 ++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/wrapper-new.nix b/pkgs/development/compilers/ghc/wrapper-new.nix
index a74a715016a3..0fb057d6f45f 100644
--- a/pkgs/development/compilers/ghc/wrapper-new.nix
+++ b/pkgs/development/compilers/ghc/wrapper-new.nix
@@ -128,6 +128,42 @@ let
           echo -n "$path:"
         done
       '';
+
+  #
+  # The function is kept for compatibility only.
+  # It is used in the haddock nix expression.
+  # Please don't use that package in new nix-expressions!
+  #
+  GHCGetPackages =
+    let
+      ghc761OrLater = !stdenv.lib.versionOlder ghcPlain.version "7.6.1";
+      packageDBFlag = if ghc761OrLater then "-package-db" else "-package-conf";
+    in
+      writeScript "ghc-get-packages.sh" ''
+        #! ${stdenv.shell}
+        # Usage:
+        #  $1: version of GHC
+        #  $2: invocation path of GHC
+        #  $3: prefix
+        version="$1"
+        if test -z "$3"; then
+          prefix="${packageDBFlag} "
+        else
+          prefix="$3"
+        fi
+        PATH="$2:$PATH"
+        IFS=":"
+        for p in $PATH; do
+          PkgDir="$p/../lib/ghc-$version/package.conf.d"
+          for i in "$PkgDir/"*.installedconf; do
+            # output takes place here
+            test -f $i && echo -n " $prefix$i"
+          done
+        done
+        test -f "$2/../lib/ghc-$version/package.conf" && echo -n " $prefix$2/../lib/ghc-$version/package.conf"
+        '';
+
+
 in
 let
   ghc761OrLater = !stdenv.lib.versionOlder ghcPlain.version "7.6.1";
@@ -185,7 +221,7 @@ stdenv.mkDerivation {
   '');
 
   ghc = ghcPlain; # keep for now for compatibility reasons; maybe delete later
-  inherit ghcPlain GHCPackages;
+  inherit ghcPlain GHCPackages GHCGetPackages;
   inherit (ghcPlain) meta version;
 
   # support information for cabal build-support
