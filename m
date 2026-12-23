From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/47] orchard: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:46 +0000
Message-ID: <606552.patch.977f5ff9a229@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/977f5ff9a22999e01ec1969c49145d119736b35a
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orchard/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/orchard/package.nix b/pkgs/by-name/or/orchard/package.nix
index f48de66fba1d..007eeaec49af 100644
--- a/pkgs/by-name/or/orchard/package.nix
+++ b/pkgs/by-name/or/orchard/package.nix
@@ -37,7 +37,7 @@ buildGoModule rec {
 
   # ldflags based on metadata from git and source
   preBuild = ''
-    ldflags+=" -X github.com/cirruslabs/orchard/internal/version.Commit=$(cat COMMIT)"
+    ldflags+=("-X github.com/cirruslabs/orchard/internal/version.Commit=$(cat COMMIT)")
   '';
 
   subPackages = [ "cmd/orchard" ];
@@ -50,6 +50,8 @@ buildGoModule rec {
       --fish <($out/bin/orchard completion fish)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     mainProgram = "orchard";
     description = "Orchestrator for running Tart Virtual Machines on a cluster of Apple Silicon devices";
