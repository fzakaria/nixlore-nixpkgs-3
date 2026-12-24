From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] libfprint-2-tod1-broadcom-cv3plus: add updateScript
Date: Thu, 24 Dec 2026 09:41:14 +0000
Message-ID: <606832.patch.3d5a61907938@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/3d5a61907938290d62353f9fa863bc4663bf953a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 867cf5b72d74f45d0e1a5621fe7d180b8a246dd6)
---
 .../li/libfprint-2-tod1-broadcom-cv3plus/package.nix        | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
index f96a0b63ce80..26b64bf9c97d 100644
--- a/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
+++ b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
@@ -1,6 +1,7 @@
 {
   autoPatchelfHook,
   fetchgit,
+  gitUpdater,
   lib,
   libfprint-tod,
   openssl,
@@ -74,7 +75,10 @@ stdenv.mkDerivation {
       "$out/lib/libfprint-2/tod-1/libfprint-2-tod-1-broadcom-cv3plus.so"
   '';
 
-  passthru.driverPath = "/lib/libfprint-2/tod-1";
+  passthru = {
+    driverPath = "/lib/libfprint-2/tod-1";
+    updateScript = gitUpdater { rev-prefix = "upstream/"; };
+  };
 
   meta = {
     description = "Broadcom driver module for libfprint-2-tod Touch OEM Driver for Dell ControlVault v3+";
