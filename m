From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] bash: turn `bashInteractive` into a passthru
Date: Sun, 05 Aug 2018 20:32:28 +0000
Message-ID: <44521.patch.18fd06f1600b@nixpkgs.nixlore.dev>
In-Reply-To: <44521@nixpkgs.nixlore.dev>
References: <44521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44521/commits/18fd06f1600ba6c4ee32330def677ae95be30343
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/4.4.nix        | 9 ++++++++-
 pkgs/top-level/aliases.nix      | 3 +++
 pkgs/top-level/all-packages.nix | 8 +-------
 3 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/shells/bash/4.4.nix b/pkgs/shells/bash/4.4.nix
index ab89dc28828b..860757d13fb8 100644
--- a/pkgs/shells/bash/4.4.nix
+++ b/pkgs/shells/bash/4.4.nix
@@ -1,3 +1,4 @@
+let self =
 { stdenv, buildPackages
 , fetchurl, binutils ? null, bison, autoconf
 , buildPlatform, hostPlatform
@@ -5,6 +6,8 @@
 # patch for cygwin requires readline support
 , interactive ? stdenv.isCygwin, readline70 ? null
 , withDocs ? false, texinfo ? null
+
+, callPackage
 }:
 
 with stdenv.lib;
@@ -127,6 +130,10 @@ stdenv.mkDerivation rec {
   };
 
   passthru = {
+    interactive = callPackage self {
+      interactive = true;
+      withDocs = true;
+    };
     shellPath = "/bin/bash";
   };
-}
+}; in self
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3663f6e9798a..12f343765607 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -33,6 +33,9 @@ in
   ### Deprecated aliases - for backward compatibility
 
 mapAliases ({
+  # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
+  bashInteractive = lib.hiPrio bash.interactive;
+
   PPSSPP = ppsspp; # added 2017-10-01
   QmidiNet = qmidinet;  # added 2016-05-22
   accounts-qt = libsForQt5.accounts-qt; # added 2015-12-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35ed44000903..30ef4abfdc00 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6148,13 +6148,7 @@ with pkgs;
   runtimeShell = "${runtimeShellPackage}/bin/bash";
   runtimeShellPackage = bash;
 
-  bash = lowPrio (callPackage ../shells/bash/4.4.nix { });
-
-  # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
-  bashInteractive = callPackage ../shells/bash/4.4.nix {
-    interactive = true;
-    withDocs = true;
-  };
+  bash = callPackage ../shells/bash/4.4.nix { };
 
   bash-completion = callPackage ../shells/bash/bash-completion { };
 
