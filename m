From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scarab: Add version test
Date: Sun, 29 Sep 2024 00:48:12 +0000
Message-ID: <345209.patch.4468bdd90eb8@nixpkgs.nixlore.dev>
In-Reply-To: <345209@nixpkgs.nixlore.dev>
References: <345209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345209/commits/4468bdd90eb86d3b681eb2251e20b64b345e0bbb
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scarab/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
index 06e40dc16498..b803f2a927a5 100644
--- a/pkgs/by-name/sc/scarab/package.nix
+++ b/pkgs/by-name/sc/scarab/package.nix
@@ -10,6 +10,8 @@
   versionCheckHook,
   makeDesktopItem,
   nix-update-script,
+  scarab,
+  testers,
 }:
 
 buildDotnetModule (finalAttrs: {
@@ -87,7 +89,13 @@ buildDotnetModule (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests.version = testers.testVersion {
+      command = "HOME=$TMPDIR ${scarab.meta.mainProgram} --version";
+      package = scarab;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Hollow Knight mod installer and manager";
