From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] qui: copy hidden frontend files into web/dist
Date: Thu, 24 Dec 2026 09:40:56 +0000
Message-ID: <606832.patch.10ce35b32215@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/10ce35b32215056788d405bcf79a7b14dc10040a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094056.z0YTa81G8hJ9kisT5AmB_deRkzbpy2lQEibnhwrtER0@z>

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit f0c7f979884db1a5a17fbe601c888295f1c2573f)
---
 pkgs/by-name/qu/qui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 7046a009863c..e64dcee154c5 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -57,7 +57,7 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-K7JiV/R0RENiT7wcMLF5QiLUdGd1RxmYkfnOy9zcXJk=";
 
   preBuild = ''
-    cp -r ${finalAttrs.qui-web}/* web/dist
+    cp -rT ${finalAttrs.qui-web} web/dist
   '';
 
   excludedPackages = [
