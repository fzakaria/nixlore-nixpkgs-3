From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] appimageTools: add shellcheck to appimage-exec.sh
Date: Tue, 10 Mar 2020 17:55:56 +0000
Message-ID: <82266.patch.3f9131d86b96@nixpkgs.nixlore.dev>
In-Reply-To: <82266@nixpkgs.nixlore.dev>
References: <82266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82266/commits/3f9131d86b960b8c758fe04f984db216661ae5ed
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/appimage-exec.sh | 2 ++
 pkgs/build-support/appimage/default.nix      | 8 ++++++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/appimage/appimage-exec.sh b/pkgs/build-support/appimage/appimage-exec.sh
index ef941c6cdb32..7831debf2110 100755
--- a/pkgs/build-support/appimage/appimage-exec.sh
+++ b/pkgs/build-support/appimage/appimage-exec.sh
@@ -1,4 +1,6 @@
 #!@shell@
+# shellcheck shell=bash
+
 if [ -n "$DEBUG" ] ; then
   set -x
 fi
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index a77882810135..5edf1048a88d 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -4,11 +4,15 @@
 , lib, runCommand }:
 
 rec {
-  appimage-exec = pkgs.substituteAll {
+  appimage-exec = with pkgs; substituteAll {
     src = ./appimage-exec.sh;
     isExecutable = true;
     dir = "bin";
-    path = with pkgs; lib.makeBinPath [ pv ripgrep file radare2 libarchive jq squashfsTools coreutils bash ];
+    path = lib.makeBinPath [ shellcheck pv ripgrep file radare2 libarchive jq squashfsTools coreutils bash ];
+    #checkPhase is not enabled in substituteAll
+    postInstall = ''
+      ${shellcheck}/bin/shellcheck $out/bin/appimage-exec.sh
+    '';
   };
 
   extract = { name, src }: runCommand "${name}-extracted" {
