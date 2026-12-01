From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ilspycmd: add versionCheckHook
Date: Tue, 01 Dec 2026 15:19:31 +0000
Message-ID: <596145.patch.1a5d7229324a@nixpkgs.nixlore.dev>
In-Reply-To: <596145@nixpkgs.nixlore.dev>
References: <596145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596145/commits/1a5d7229324a19dd7f57511cbef09bbe43bdd0a7
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/ilspycmd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
index b443c54652ed..ce7c2805149d 100644
--- a/pkgs/by-name/il/ilspycmd/package.nix
+++ b/pkgs/by-name/il/ilspycmd/package.nix
@@ -8,6 +8,7 @@
   darwin,
   glibcLocales,
   gitMinimal,
+  versionCheckHook,
 }:
 buildDotnetModule.override
   {
@@ -100,6 +101,9 @@ buildDotnetModule.override
 
     doCheck = true;
 
+    nativeCheckInputs = [ versionCheckHook ];
+    doInstallCheck = true;
+
     meta = {
       description = "Tool for decompiling .NET assemblies and generating portable PDBs";
       mainProgram = "ilspycmd";
