From: "Johannes Bornhold" <johannes@bornhold.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Pass platform specific find flags for executables (needed by darwin)
Date: Sat, 05 Sep 2015 12:00:29 +0000
Message-ID: <9667.patch.4affe491b7e9@nixpkgs.nixlore.dev>
In-Reply-To: <9667@nixpkgs.nixlore.dev>
References: <9667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9667/commits/4affe491b7e984c852939c241e58a07f9e3fbf35
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces findExecutablesFlags as a variable which can be used to customize
the parameters for platform. So far used for darwin because it uses a find
which does not support "-perms /0100" whereas cygwin does not support "-perms
+0100" anymore.
---
 pkgs/build-support/builder-defs/builder-defs.nix | 2 +-
 pkgs/build-support/setup-hooks/patch-shebangs.sh | 2 +-
 pkgs/stdenv/darwin/default.nix                   | 1 +
 3 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/builder-defs/builder-defs.nix b/pkgs/build-support/builder-defs/builder-defs.nix
index e7c64501614c..10a7d1be9245 100644
--- a/pkgs/build-support/builder-defs/builder-defs.nix
+++ b/pkgs/build-support/builder-defs/builder-defs.nix
@@ -569,7 +569,7 @@ let inherit (builtins) head tail trace; in
      # Interpreters that are already in the store are left untouched.
          echo "patching script interpreter paths"
          local f
-         for f in $(find "${dir}" -xtype f -perm /0100); do
+         for f in $(find "${dir}" -xtype f ''${findExecutablesFlags:--perm /0100}); do
              local oldPath=$(sed -ne '1 s,^#![ ]*\([^ ]*\).*$,\1,p' "$f")
              if test -n "$oldPath" -a "''${oldPath:0:''${#NIX_STORE}}" != "$NIX_STORE"; then
                  local newPath=$(type -P $(basename $oldPath) || true)
diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 44ebad0d593b..d482653d59e0 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -18,7 +18,7 @@ patchShebangs() {
     local oldInterpreterLine
     local newInterpreterLine
 
-    find "$dir" -type f -perm /0100 | while read f; do
+    find "$dir" -type f ${findExecutablesFlags:--perm /0100} | while read f; do
         if [ "$(head -1 "$f" | head -c +2)" != '#!' ]; then
             # missing shebang => not a script
             continue
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 9ad2c8504d1a..4d41e3c69c35 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -47,6 +47,7 @@ rec {
     export NIX_DONT_SET_RPATH=1
     export NIX_NO_SELF_RPATH=1
     dontFixLibtool=1
+    findExecutablesFlags="-perm +0100" # the Darwin find does not support /0100
     stripAllFlags=" " # the Darwin "strip" command doesn't know "-s"
     xargsFlags=" "
     export MACOSX_DEPLOYMENT_TARGET=10.7
