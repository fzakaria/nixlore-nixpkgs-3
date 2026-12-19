From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zvbi: separateDebugInfo
Date: Sat, 19 Dec 2026 11:12:28 +0000
Message-ID: <604610.patch.42039ff0449b@nixpkgs.nixlore.dev>
In-Reply-To: <604610@nixpkgs.nixlore.dev>
References: <604610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604610/commits/42039ff0449b5e6f96443cca8b8fa092a0536cde
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of just stipping symbols move them into a sperate output
---
 pkgs/by-name/zv/zvbi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
index 5f5dc81de0e9..cf977d5dd284 100644
--- a/pkgs/by-name/zv/zvbi/package.nix
+++ b/pkgs/by-name/zv/zvbi/package.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
       # musl does not support TZDIR, used by the tzdata setup hook.
       !stdenv.hostPlatform.isMusl;
 
+  separateDebugInfo = true;
+
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     updateScript = gitUpdater { rev-prefix = "v"; };
