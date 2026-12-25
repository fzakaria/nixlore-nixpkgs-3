From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] bifrost: refresh ui npmDepsHash in updateScript
Date: Fri, 25 Dec 2026 16:22:09 +0000
Message-ID: <607281.patch.14044a3b3cff@nixpkgs.nixlore.dev>
In-Reply-To: <607281@nixpkgs.nixlore.dev>
References: <607281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607281/commits/14044a3b3cffdc2695f1dd805ebe5b413fe422f0
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi-Bolt (Claude Opus 5.5)
---
 pkgs/by-name/bi/bifrost/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bifrost/package.nix b/pkgs/by-name/bi/bifrost/package.nix
index b35f7663bf37..dedfe54670fb 100644
--- a/pkgs/by-name/bi/bifrost/package.nix
+++ b/pkgs/by-name/bi/bifrost/package.nix
@@ -100,7 +100,12 @@ buildGo127Module (finalAttrs: {
   passthru = {
     inherit ui;
     tests = { inherit (nixosTests) bifrost; };
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "ui"
+      ];
+    };
   };
 
   meta = {
