From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vips: fix meta.changelog and meta.license
Date: Sun, 29 Nov 2026 16:23:43 +0000
Message-ID: <595108.patch.c9a97d61b1aa@nixpkgs.nixlore.dev>
In-Reply-To: <595108@nixpkgs.nixlore.dev>
References: <595108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595108/commits/c9a97d61b1aa711938bd5b4d8d75613fae44295b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use src.tag in the changelog URL. The license is LGPL-2.1-or-later
according to README.md.
---
 pkgs/by-name/vi/vips/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index a13544de63d2..7253e8b508ef 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -174,10 +174,10 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/libvips/libvips/blob/${finalAttrs.src.rev}/ChangeLog";
+    changelog = "https://github.com/libvips/libvips/blob/${finalAttrs.src.tag}/ChangeLog";
     homepage = "https://www.libvips.org/";
     description = "Image processing system for large images";
-    license = lib.licenses.lgpl2Plus;
+    license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
       kovirobi
       anthonyroussel
