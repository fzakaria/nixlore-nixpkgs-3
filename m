From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fclones: fix build
Date: Sat, 02 Jan 2027 16:36:31 +0000
Message-ID: <610674.patch.79261cc9ecc1@nixpkgs.nixlore.dev>
In-Reply-To: <610674@nixpkgs.nixlore.dev>
References: <610674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610674/commits/79261cc9ecc1def7c9c0fd0b7fb3ec61e87901ee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6dc6176134b08ef91c494f3d5cf20012ffcfb0e)
---
 pkgs/by-name/fc/fclones/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fc/fclones/package.nix b/pkgs/by-name/fc/fclones/package.nix
index 46ccf35daf95..c569cc229ce7 100644
--- a/pkgs/by-name/fc/fclones/package.nix
+++ b/pkgs/by-name/fc/fclones/package.nix
@@ -29,6 +29,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkFlags = [
     # ofborg sometimes fails with "Resource temporarily unavailable"
     "--skip=cache::test::return_none_if_different_transform_was_used"
+    # Nix sandbox returns ENOTSUP for xattrs
+    "--skip=reflink::test::test_reflink_command_fills_file_with_content_anyos"
+    "--skip=reflink::test::test_reflink_command_fills_file_with_content_not_ioctl_linux"
+    "--skip=reflink::test::test_reflink_command_works_with_files_too_large_anyos"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
