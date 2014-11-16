From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linux stdenv bash: use same name as glibc
Date: Sun, 16 Nov 2014 00:19:39 +0000
Message-ID: <4998.patch.fdabe51bbeee@nixpkgs.nixlore.dev>
In-Reply-To: <4998@nixpkgs.nixlore.dev>
References: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998/commits/fdabe51bbeee768cabc64796723abefadfa8cbf4
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/default.nix  | 13 +++++++++++--
 pkgs/stdenv/linux/default.nix |  2 +-
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/bash/default.nix b/pkgs/shells/bash/default.nix
index ca12c26f256c..99f7a3aed79a 100644
--- a/pkgs/shells/bash/default.nix
+++ b/pkgs/shells/bash/default.nix
@@ -1,4 +1,11 @@
-{ stdenv, fetchurl, readline ? null, interactive ? false, texinfo ? null, bison }:
+{ stdenv
+, fetchurl
+, readline ? null, interactive ? false
+, texinfo ? null
+, bison
+, combineWithLibc ? false
+, glibc ? null
+}:
 
 assert interactive -> readline != null;
 
@@ -8,7 +15,9 @@ let
 in
 
 stdenv.mkDerivation rec {
-  name = "${realName}-p${toString (builtins.length patches)}";
+  name = if combineWithLibc
+    then glibc.name
+    else "${realName}-p${toString (builtins.length patches)}";
 
   src = fetchurl {
     url = "mirror://gnu/bash/${realName}.tar.gz";
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 1e8ea79f41f7..19e14f6c0df6 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -190,8 +190,8 @@ rec {
 
     overrides = pkgs: {
       inherit (stage1.pkgs) perl binutils paxctl;
-      # This is the full, dynamically linked, final Glibc.
       glibc = pkgs.glibc.override { combineWithShell = true; };
+      bash = pkgs.bash.override { combineWithLibc = true; };
     };
   };
 
