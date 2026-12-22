From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshfs: move sshfs alias to aliases.nix and use sshfs-fuse
Date: Tue, 22 Dec 2026 12:18:20 +0000
Message-ID: <605965.patch.ab1f0b405449@nixpkgs.nixlore.dev>
In-Reply-To: <605965@nixpkgs.nixlore.dev>
References: <605965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605965/commits/ab1f0b405449503e712cd938301370b07376f46e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++--
 pkgs/by-name/ap/apache-airflow/providers.nix        | 2 +-
 pkgs/by-name/rm/rmount/package.nix                  | 4 ++--
 pkgs/by-name/si/sirikali/package.nix                | 4 ++--
 pkgs/by-name/x2/x2goserver/package.nix              | 4 ++--
 pkgs/kde/gear/kdeconnect-kde/default.nix            | 6 +++---
 pkgs/top-level/aliases.nix                          | 1 +
 pkgs/top-level/all-packages.nix                     | 2 --
 8 files changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index e22a09fdd669..00f43466e07c 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -49,7 +49,7 @@
   ripgrep,
   slang-server,
   sqlite,
-  sshfs,
+  sshfs-fuse,
   sops,
   stylish-haskell,
   tmux,
@@ -4066,7 +4066,7 @@ assertNoAdditions {
     ];
     runtimeDeps = [
       openssh
-      sshfs
+      sshfs-fuse
     ];
   };
 
diff --git a/pkgs/by-name/ap/apache-airflow/providers.nix b/pkgs/by-name/ap/apache-airflow/providers.nix
index 27bdd3aff6f0..4c696378de76 100644
--- a/pkgs/by-name/ap/apache-airflow/providers.nix
+++ b/pkgs/by-name/ap/apache-airflow/providers.nix
@@ -1024,7 +1024,7 @@
       "asyncssh"
       "paramiko"
       "pysftp"
-      "sshfs"
+      "sshfs-fuse"
     ];
     imports = [
       "airflow.providers.sftp"
diff --git a/pkgs/by-name/rm/rmount/package.nix b/pkgs/by-name/rm/rmount/package.nix
index ae2d8312eddd..39f717983092 100644
--- a/pkgs/by-name/rm/rmount/package.nix
+++ b/pkgs/by-name/rm/rmount/package.nix
@@ -4,7 +4,7 @@
   nmap,
   jq,
   cifs-utils,
-  sshfs,
+  sshfs-fuse,
   fetchFromGitHub,
   makeWrapper,
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
         nmap
         jq
         cifs-utils
-        sshfs
+        sshfs-fuse
       ]
     }
   '';
diff --git a/pkgs/by-name/si/sirikali/package.nix b/pkgs/by-name/si/sirikali/package.nix
index ec764798060f..bfbb12463c62 100644
--- a/pkgs/by-name/si/sirikali/package.nix
+++ b/pkgs/by-name/si/sirikali/package.nix
@@ -10,7 +10,7 @@
   kdePackages,
   fscrypt,
   gocryptfs,
-  sshfs,
+  sshfs-fuse,
   libgcrypt,
   libsecret,
   withKWallet ? true,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.makeBinPath [
       fscrypt
       gocryptfs
-      sshfs
+      sshfs-fuse
     ])
   ];
 
diff --git a/pkgs/by-name/x2/x2goserver/package.nix b/pkgs/by-name/x2/x2goserver/package.nix
index c84758e9759c..68dc404ccdb8 100644
--- a/pkgs/by-name/x2/x2goserver/package.nix
+++ b/pkgs/by-name/x2/x2goserver/package.nix
@@ -30,7 +30,7 @@
   lsof,
   pwgen,
   openssh,
-  sshfs,
+  sshfs-fuse,
   bash,
 }:
 
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
           lsof
           pwgen
           openssh
-          sshfs
+          sshfs-fuse
           xauth
           xinit
           xrandr
diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
index 8a34ac56f301..3f3b59da99cf 100644
--- a/pkgs/kde/gear/kdeconnect-kde/default.nix
+++ b/pkgs/kde/gear/kdeconnect-kde/default.nix
@@ -2,7 +2,7 @@
   lib,
   mkKdeDerivation,
   replaceVars,
-  sshfs,
+  sshfs-fuse,
   qtbase,
   qtconnectivity,
   qtmultimedia,
@@ -18,14 +18,14 @@ mkKdeDerivation {
 
   patches = [
     (replaceVars ./hardcode-sshfs-path.patch {
-      sshfs = lib.getExe sshfs;
+      sshfs = lib.getExe sshfs-fuse;
     })
   ];
 
   # Hardcoded as a QString, which is UTF-16 so Nix can't pick it up automatically
   postFixup = ''
     mkdir -p $out/nix-support
-    echo "${sshfs}" > $out/nix-support/depends
+    echo "${sshfs-fuse}" > $out/nix-support/depends
   '';
 
   extraNativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8a448c55f878..96076acc2c01 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2723,6 +2723,7 @@ mapAliases {
   ssh-ashkpass-fullscreen = throw "'ssh-askpass-fullscreen' has been removed as it depended on the deprecated GTK2 engine."; # Added 2026-08-03
   ssh-openpgpg-auth = throw "'ssh-openpgpg-auth' has been removed as it is no longer maintained."; # Added 2026-10-23
   sshd-openpgpg-auth = throw "'sshd-openpgpg-auth' has been removed as it is no longer maintained and fails a few tests."; # Added 2026-10-23
+  sshfs = sshfs-fuse; # Added 2017-08-14
   ssl-proxy = throw "'ssl-proxy' has been removed as it was unmaintained both upstream and in nixpkgs, pinned to dangerously old version of go crypto."; # Added 2026-10-17
   ssm-agent = throw "'ssm-agent' has been renamed to/replaced by 'amazon-ssm-agent'"; # Converted to throw 2025-10-27
   stac-validator = warnAlias "'stac-validator' has been renamed to 'stac-valid', following upstream's rename" stac-valid; # Added 2026-11-21
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf1341463d5c..8dffdca91c2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2500,8 +2500,6 @@ with pkgs;
 
   splot = haskell.lib.compose.justStaticExecutables haskellPackages.splot;
 
-  sshfs = sshfs-fuse; # added 2017-08-14
-
   inherit (callPackages ../tools/misc/sshx { })
     sshx
     sshx-server
