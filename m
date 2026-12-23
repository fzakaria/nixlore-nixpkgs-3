From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/47] bark-server: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:25 +0000
Message-ID: <606552.patch.fab7a1d3f284@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/fab7a1d3f284f2a9b025411a82298dc8d95f56ab
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bark-server/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bark-server/package.nix b/pkgs/by-name/ba/bark-server/package.nix
index afb06eeaecd6..fdfc09100f58 100644
--- a/pkgs/by-name/ba/bark-server/package.nix
+++ b/pkgs/by-name/ba/bark-server/package.nix
@@ -36,8 +36,8 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X \"main.buildDate=$(<SOURCE_DATE_EPOCH)\""
-    ldflags+=" -X main.commitID==$(<COMMIT)"
+    ldflags+=("-X \"main.buildDate=$(<SOURCE_DATE_EPOCH)\"")
+    ldflags+=("-X main.commitID==$(<COMMIT)")
   '';
 
   # All tests require network
@@ -53,6 +53,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Backend of Bark, an iOS App which allows you to push customed notifications to your iPhone";
     homepage = "https://github.com/Finb/bark-server";
