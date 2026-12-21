From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] qui: copy hidden frontend files into web/dist
Date: Mon, 21 Dec 2026 23:17:42 +0000
Message-ID: <605759.patch.f0c7f979884d@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/f0c7f979884db1a5a17fbe601c888295f1c2573f
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231742.HYaUed4JNs7Vz95VKQfg8nzxwYD0ALrhvg7SBWlt7n4@z>

Assisted-by: OpenCode (Claude Opus 5.5)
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
