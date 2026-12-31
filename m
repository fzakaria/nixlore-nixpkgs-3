From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] libcaca: add pkgConfigModules and test
Date: Thu, 31 Dec 2026 11:25:50 +0000
Message-ID: <609787.patch.0503fbe8ea66@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/0503fbe8ea664b6518841277276388feb7477dee
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112550.yWx_bF2SZU_K6jYnh3iIgtQeGgeWXQTJxG3QCpwapT8@z>

---
 pkgs/by-name/li/libcaca/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libcaca/package.nix b/pkgs/by-name/li/libcaca/package.nix
index 4101a095ee19..fb46b6223672 100644
--- a/pkgs/by-name/li/libcaca/package.nix
+++ b/pkgs/by-name/li/libcaca/package.nix
@@ -9,6 +9,7 @@
   libx11,
   ncurses,
   pkg-config,
+  testers,
   zlib,
   x11Support ? !stdenv.hostPlatform.isDarwin,
 }:
@@ -72,6 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
     mv $bin/bin/caca-config $dev/bin/caca-config
   '';
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -96,5 +101,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.wtfpl;
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [
+      "caca"
+      "caca++"
+    ];
   };
 })
