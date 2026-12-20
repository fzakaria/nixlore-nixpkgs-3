From: "steve winston" <stevewinston222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ida-free: fix download URL format
Date: Sun, 20 Dec 2026 11:32:11 +0000
Message-ID: <605036.patch.d284dd378f4c@nixpkgs.nixlore.dev>
In-Reply-To: <605036@nixpkgs.nixlore.dev>
References: <605036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605036/commits/d284dd378f4cf44ff5db0cfe283c6a8c880e4654
X-GitHub-Login: SteveWinst10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ida-free/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index e07daa88bb21..6accfa4c1e99 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = requireFile {
     name = "ida-free-pc_${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}_x64linux.run";
-    url = "https://my.hex-rays.com/dashboard/download-center/installers/release/${finalAttrs.version}/ida-free";
+    url = "https://my.hex-rays.com/dashboard/download-center/installers/release/ida-free/${finalAttrs.version}";
     hash = "sha256-eSX6/nT9joEMs48qFq92qT8Qr25B38xy4FxxaPIOwLw=";
   };
 
