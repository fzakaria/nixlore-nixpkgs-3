From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-prefetch-script: add nix-prefetch-torrent
Date: Sat, 12 Dec 2026 17:56:11 +0000
Message-ID: <601444.patch.db20fdf02cc1@nixpkgs.nixlore.dev>
In-Reply-To: <601444@nixpkgs.nixlore.dev>
References: <601444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601444/commits/db20fdf02cc1f1b8aa9874b0fc456f7d7cbb9981
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix-prefetch-scripts/default.nix             | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix                  |  1 +
 2 files changed, 17 insertions(+)

diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index 979552321d2d..91e96f3b7d15 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -16,10 +16,13 @@
   git-lfs,
   gnugrep,
   gnused,
+  iproute2,
   jq,
   mercurial,
   pijul,
+  rqbit,
   subversion,
+  transmission_4,
 }:
 
 let
@@ -98,6 +101,18 @@ rec {
     cacert
     jq
   ];
+  nix-prefetch-torrent =
+    mkPrefetchScript "torrent" ../../../build-support/fetchtorrent/nix-prefetch-torrent
+      [
+        cacert
+        gawk
+        gnugrep
+        gnused
+        iproute2
+        jq
+        rqbit
+        transmission_4
+      ];
 
   nix-prefetch-scripts = buildEnv {
     name = "nix-prefetch-scripts";
@@ -111,6 +126,7 @@ rec {
       nix-prefetch-hg
       nix-prefetch-svn
       nix-prefetch-pijul
+      nix-prefetch-torrent
     ];
 
     meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1794d8a4803..a84dabf6f51a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9565,6 +9565,7 @@ with pkgs;
     nix-prefetch-hg
     nix-prefetch-pijul
     nix-prefetch-svn
+    nix-prefetch-torrent
     nix-prefetch-scripts
     ;
 
