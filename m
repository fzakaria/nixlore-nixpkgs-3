From: "Ross Schulman" <ross@rbs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix version string in replaceVars
Date: Thu, 22 Oct 2026 00:08:51 +0000
Message-ID: <577127.patch.63ae7acceb8d@nixpkgs.nixlore.dev>
In-Reply-To: <577127@nixpkgs.nixlore.dev>
References: <577127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577127/commits/63ae7acceb8d0a156039c5b2e95f0f9d632ef7bc
X-GitHub-Login: rschulman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yoke/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yo/yoke/package.nix b/pkgs/by-name/yo/yoke/package.nix
index 238b0cdd3023..0b2df6867785 100644
--- a/pkgs/by-name/yo/yoke/package.nix
+++ b/pkgs/by-name/yo/yoke/package.nix
@@ -34,7 +34,7 @@ buildGo127Module (finalAttrs: {
   patches = [
     # patch out debug.ReadBuildInfo since version information is not available with buildGoModule
     (replaceVars ./version.patch {
-      version = finalAttrs.version;
+      version = "v${finalAttrs.version}";
     })
   ];
 
