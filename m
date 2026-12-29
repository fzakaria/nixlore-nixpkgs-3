From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/35] mkvtoolnix: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:02 +0000
Message-ID: <608806.patch.42c90eeddcf0@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/42c90eeddcf0d6338fc40eb51e361c70c7ae155a
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/mk/mkvtoolnix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mk/mkvtoolnix/package.nix b/pkgs/by-name/mk/mkvtoolnix/package.nix
index d98aaf0d141f..90e6b417295a 100644
--- a/pkgs/by-name/mk/mkvtoolnix/package.nix
+++ b/pkgs/by-name/mk/mkvtoolnix/package.nix
@@ -139,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Cross-platform tools for Matroska";
     homepage = "https://mkvtoolnix.download/";
     license = lib.licenses.gpl2Only;
-    mainProgram = if withGUI then "mkvtoolnix-gui" else "mkvtoolnix";
+    mainProgram = if withGUI then "mkvtoolnix-gui" else "mkvmerge";
     maintainers = with lib.maintainers; [
       rnhmjoj
     ];
