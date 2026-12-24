From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] libfprint-2-tod1-broadcom: add updateScript
Date: Thu, 24 Dec 2026 09:41:12 +0000
Message-ID: <606832.patch.1384bcce1386@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/1384bcce1386ac86b72719f8bb60d45d20e4dbbb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13a0638ea3a948d1d690ac8868ed89ab486a892a)
---
 pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
index 0ea9d2dd8c15..c7d4f51fc685 100644
--- a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
+++ b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
@@ -1,6 +1,7 @@
 {
   autoPatchelfHook,
   fetchgit,
+  gitUpdater,
   lib,
   libfprint-tod,
   openssl,
@@ -77,7 +78,10 @@ stdenv.mkDerivation {
       "$out/lib/libfprint-2/tod-1/libfprint-2-tod-1-broadcom.so"
   '';
 
-  passthru.driverPath = "/lib/libfprint-2/tod-1";
+  passthru = {
+    driverPath = "/lib/libfprint-2/tod-1";
+    updateScript = gitUpdater { rev-prefix = "upstream/"; };
+  };
 
   meta = {
     description = "Broadcom driver module for libfprint-2-tod Touch OEM Driver for Dell ControlVault v3";
