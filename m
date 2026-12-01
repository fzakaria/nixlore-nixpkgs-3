From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ilspycmd: add nix-update-script
Date: Tue, 01 Dec 2026 15:19:32 +0000
Message-ID: <596145.patch.3aacdeb5f7e5@nixpkgs.nixlore.dev>
In-Reply-To: <596145@nixpkgs.nixlore.dev>
References: <596145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596145/commits/3aacdeb5f7e5f6abb8e72ad652ea4ae8dc057f8b
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/ilspycmd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
index ce7c2805149d..d810dafa6d77 100644
--- a/pkgs/by-name/il/ilspycmd/package.nix
+++ b/pkgs/by-name/il/ilspycmd/package.nix
@@ -9,6 +9,7 @@
   glibcLocales,
   gitMinimal,
   versionCheckHook,
+  nix-update-script,
 }:
 buildDotnetModule.override
   {
@@ -104,6 +105,8 @@ buildDotnetModule.override
     nativeCheckInputs = [ versionCheckHook ];
     doInstallCheck = true;
 
+    passthru.updateScript = nix-update-script { };
+
     meta = {
       description = "Tool for decompiling .NET assemblies and generating portable PDBs";
       mainProgram = "ilspycmd";
