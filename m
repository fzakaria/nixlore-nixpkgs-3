From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libdvdcss: correct license, update links and adopt
Date: Sun, 13 Dec 2026 03:26:14 +0000
Message-ID: <601658.patch.60638f0de167@nixpkgs.nixlore.dev>
In-Reply-To: <601658@nixpkgs.nixlore.dev>
References: <601658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601658/commits/60638f0de167ce50d5db7eba57c587166bdd72f8
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libdvdcss/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libdvdcss/package.nix b/pkgs/by-name/li/libdvdcss/package.nix
index a2598c562104..6081e4ec0060 100644
--- a/pkgs/by-name/li/libdvdcss/package.nix
+++ b/pkgs/by-name/li/libdvdcss/package.nix
@@ -30,10 +30,16 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
-    homepage = "http://www.videolan.org/developers/libdvdcss.html";
-    changelog = "https://code.videolan.org/videolan/libdvdcss/blob/${finalAttrs.src.tag}/NEWS";
     description = "Library for decrypting DVDs";
-    license = lib.licenses.gpl2;
+    homepage = "https://www.videolan.org/developers/libdvdcss.html";
+    changelog = "https://code.videolan.org/videolan/libdvdcss/-/blob/${finalAttrs.src.tag}/NEWS";
+    license =
+      with lib.licenses;
+      AND [
+        gpl2Plus
+        lgpl21Plus # dvdcss/version.h
+      ];
+    maintainers = with lib.maintainers; [ iamanaws ];
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "libdvdcss" ];
   };
