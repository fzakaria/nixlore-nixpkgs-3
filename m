From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/47] lazyhetzner: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:40 +0000
Message-ID: <606552.patch.b462aacb4682@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/b462aacb4682b344b9a3c9f9267dde916ebed1fc
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyhetzner/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazyhetzner/package.nix b/pkgs/by-name/la/lazyhetzner/package.nix
index d02b006cbf73..b8bfdeedcb48 100644
--- a/pkgs/by-name/la/lazyhetzner/package.nix
+++ b/pkgs/by-name/la/lazyhetzner/package.nix
@@ -34,8 +34,8 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X github.com/grammeaway/lazyhetzner/cmd.commit=$(cat COMMIT)"
-    ldflags+=" -X github.com/grammeaway/lazyhetzner/cmd.date=$(cat SOURCE_DATE_EPOCH)"
+    ldflags+=("-X github.com/grammeaway/lazyhetzner/cmd.commit=$(cat COMMIT)")
+    ldflags+=("-X github.com/grammeaway/lazyhetzner/cmd.date=$(cat SOURCE_DATE_EPOCH)")
   '';
 
   doInstallCheck = true;
@@ -44,6 +44,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "TUI for managing Hetzner Cloud resources";
     homepage = "https://github.com/grammeaway/lazyhetzner";
