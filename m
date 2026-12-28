From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] ipxe: enable structuredAttrs
Date: Mon, 28 Dec 2026 00:54:44 +0000
Message-ID: <608285.patch.edc3f88d4d3d@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/edc3f88d4d3dd2948f43ae67b543c3e2e02549bf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index 4d614d1b019c..8795d24d7eb4 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -163,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
   postPatch = optionalString isAarch64 ''
-    substituteInPlace src/util/genfsimg --replace-fail "	syslinux " "	true "
+    substituteInPlace src/util/genfsimg --replace-fail "  syslinux " "  true "
   '';
 
   configurePhase = ''
@@ -202,6 +202,8 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Network boot firmware";
     homepage = "https://ipxe.org/";
