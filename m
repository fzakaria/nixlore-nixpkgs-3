From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: Add --disable-pie if isStatic && isAarch64
Date: Sun, 15 Mar 2026 11:00:30 +0000
Message-ID: <500039.patch.ce330a1a9556@nixpkgs.nixlore.dev>
In-Reply-To: <500039@nixpkgs.nixlore.dev>
References: <500039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500039/commits/ce330a1a95566362e62662900e519288c9b76acc
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be broken in a way that the configure script does not
detect, causing PIE to still be enabled, resulting in linker errors
and/or broken executables, depending on exact configuration. Add a
specific workaround in this case.
---
 pkgs/by-name/qe/qemu/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index be5822e4ef36..6bbbd1970891 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -350,7 +350,13 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!pluginsSupport) "--disable-plugins"
   ++ lib.optional (!enableBlobs) "--disable-install-blobs"
   ++ lib.optional userOnly "--disable-system"
-  ++ lib.optional stdenv.hostPlatform.isStatic "--static";
+  ++ lib.optional stdenv.hostPlatform.isStatic "--static"
+  # Works around: https://github.com/NixOS/nixpkgs/issues/464805
+  # We should revisit this when pkgsStatic is static-pie by default.
+  # (Note that --disable-pie causes -fno-pie -no-pie to be passed, overriding Nixpkg's hardening handling.
+  # Therefore it should be limited to affected platforms.
+  # See: https://gitlab.com/qemu-project/qemu/-/blob/v10.2.1/meson.build?ref_type=tags#L462-482 for details.)
+  ++ lib.optional (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isAarch64) "--disable-pie";
 
   dontWrapGApps = true;
 
