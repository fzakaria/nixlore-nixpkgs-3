From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP: navidrome: only for my testing
Date: Sat, 19 Dec 2026 21:37:41 +0000
Message-ID: <604810.patch.beb9cd173dac@nixpkgs.nixlore.dev>
In-Reply-To: <604810@nixpkgs.nixlore.dev>
References: <604810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604810/commits/beb9cd173dac8f47cb7f50f7988580e1ebbb6dba
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome-unwrapped/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/navidrome-unwrapped/package.nix b/pkgs/by-name/na/navidrome-unwrapped/package.nix
index 644a0f68b146..e2cb0adeec23 100644
--- a/pkgs/by-name/na/navidrome-unwrapped/package.nix
+++ b/pkgs/by-name/na/navidrome-unwrapped/package.nix
@@ -23,14 +23,14 @@ buildGo127Module (finalAttrs: {
   src = fetchFromGitHub {
     owner = "navidrome";
     repo = "navidrome";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-yJtIVKwZ9aqxjwWmSCtMQbbNggYgzHoS0xHY12PsR1M=";
+    rev = "9f47a1c";
+    hash = "sha256-rY9lm3u4WUUxR3LgC6qvgCozoRt3fM9bGEjuXzKmRsQ=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  vendorHash = "sha256-VtInoZcG4ehWW4/AcM7+4SDNxFCRPrQ8qrTfQOOFNEg=";
+  vendorHash = "sha256-ZaZNfHKehexVXU/Auosi4a/zpOeUG0Fawt6mBXsuO1c=";
 
   npmRoot = "ui";
 
@@ -59,6 +59,7 @@ buildGo127Module (finalAttrs: {
   excludedPackages = [
     "plugins"
     "tools/ctxvariant"
+    "tools/sqltext"
   ];
 
   ldflags = [
