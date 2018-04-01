From: =?utf-8?b?Q2xhZXMgV2FsbGluICjpn4vlmInoqqAp?= <claes.wallin@greatsinodevelopment.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libseccomp: only on Linux
Date: Sun, 01 Apr 2018 03:18:48 +0000
Message-ID: <38280.patch.069e7d7c8693@nixpkgs.nixlore.dev>
In-Reply-To: <38280@nixpkgs.nixlore.dev>
References: <38280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38280/commits/069e7d7c86931b806b066ff00cdc0bdfb8b692e8
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixUnstable is broken on Darwin, because libseccomp was accidentally
enabled in commit 26e8d58cb545004acb7cbd00db81a402923a2445 (merged in
commit cd7047c46169b935719ed5f19f693d97bd760ec7).

Enable libseccomp only on Linux, make it null on other platforms, as
it was before the change.
---
 lib/meta.nix                                  | 2 +-
 pkgs/tools/package-management/nix/default.nix | 2 +-
 pkgs/top-level/all-packages.nix               | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 8516cc1cd6f1..832ca5f8bba6 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -87,5 +87,5 @@ rec {
         else { parsed = elem; };
     in lib.matchAttrs pattern platform;
 
-  enableIfAvailable = p: if p.meta.available or true then [ p ] else [];
+  enableIfAvailable = p: if builtins.isAttrs p && p.meta.available or true then [ p ] else [];
 }
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 677c3896fc12..0cc4d812cc52 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -60,7 +60,7 @@ let
           hostPlatform != buildPlatform && hostPlatform ? nix && hostPlatform.nix ? system
       ) ''--with-system=${hostPlatform.nix.system}''
          # RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50
-      ++ lib.optional (!libseccomp.meta.available) "--disable-seccomp-sandboxing";
+      ++ lib.optional (!(builtins.isAttrs libseccomp && libseccomp.meta.available)) "--disable-seccomp-sandboxing";
 
     makeFlags = "profiledir=$(out)/etc/profile.d";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2fd033841d4..dfa8da7e8797 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9821,7 +9821,7 @@ with pkgs;
 
   libgroove = callPackage ../development/libraries/libgroove { };
 
-  libseccomp = callPackage ../development/libraries/libseccomp { };
+  libseccomp = if stdenv.isLinux then callPackage ../development/libraries/libseccomp { } else null;
 
   libsecret = callPackage ../development/libraries/libsecret { };
 
