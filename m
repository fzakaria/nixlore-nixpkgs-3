From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] libvpx: fix loongarch64-linux build
Date: Thu, 21 May 2026 14:27:44 +0000
Message-ID: <522675.patch.7f40b8f65718@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/7f40b8f65718a24658e4e2e1c6d54835430e9632
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvpx/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libvpx/package.nix b/pkgs/by-name/li/libvpx/package.nix
index a4b94e1e3989..9e5e4e5ae749 100644
--- a/pkgs/by-name/li/libvpx/package.nix
+++ b/pkgs/by-name/li/libvpx/package.nix
@@ -228,10 +228,8 @@ stdenv.mkDerivation (finalAttrs: {
       experimentalSpatialSvcSupport || experimentalFpMbStatsSupport || experimentalEmulateHardwareSupport
     ) "experimental")
   ]
-  ++ optionals (target != null) [
-    "--target=${target}"
-    (lib.optionalString stdenv.hostPlatform.isCygwin "--enable-static-msvcrt")
-  ]
+  ++ optional (target != null) "--target=${target}"
+  ++ optional (target != null && isCygwin) "--enable-static-msvcrt"
   # Experimental features
   ++ optional experimentalSpatialSvcSupport "--enable-spatial-svc"
   ++ optional experimentalFpMbStatsSupport "--enable-fp-mb-stats"
