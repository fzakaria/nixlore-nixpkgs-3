From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] rea: use procps for Linux process capture
Date: Thu, 24 Dec 2026 07:07:19 +0000
Message-ID: <606803.patch.bf332f86f8c6@nixpkgs.nixlore.dev>
In-Reply-To: <606803@nixpkgs.nixlore.dev>
References: <606803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606803/commits/bf332f86f8c6b50fc3140ea35f328792e632f6b8
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/re/rea/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index 9c6295e3df3a..5bafbf65a338 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   nix-update-script,
   nodejs,
+  procps,
   versionCheckHook,
 }:
 
@@ -54,6 +55,14 @@ buildNpmPackage (finalAttrs: {
     ++ lib.optional hostPlatform.isLinux "--libc=${hostPlatform.libc}"
   );
 
+  preBuild = lib.optionalString hostPlatform.isLinux ''
+    # Setup registers Node and the REA script directly. Resolve ps for both entry points.
+    substituteInPlace src/process/systemPs.ts \
+      --replace-fail '  "/run/current-system/sw/bin/ps",' \
+      '  "/run/current-system/sw/bin/ps",
+        "${lib.getExe' procps "ps"}",'
+  '';
+
   npmBuildScript = "compile";
 
   postBuild = ''
