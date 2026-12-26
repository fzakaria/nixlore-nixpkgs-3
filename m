From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harsh: 0.14.5 -> 0.14.7
Date: Sat, 26 Dec 2026 20:09:31 +0000
Message-ID: <607747.patch.6af5533c53c5@nixpkgs.nixlore.dev>
In-Reply-To: <607747@nixpkgs.nixlore.dev>
References: <607747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607747/commits/6af5533c53c503e900d5531538b77514de83bb61
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model: Claude Sonnet 5.6)
---
 pkgs/by-name/ha/harsh/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/harsh/package.nix b/pkgs/by-name/ha/harsh/package.nix
index f128b21e5a54..e2b13e2cafd9 100644
--- a/pkgs/by-name/ha/harsh/package.nix
+++ b/pkgs/by-name/ha/harsh/package.nix
@@ -3,20 +3,27 @@
   buildGoModule,
   fetchFromGitHub,
   writableTmpDirAsHomeHook,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "harsh";
-  version = "0.14.5";
+  version = "0.14.7";
 
   src = fetchFromGitHub {
     owner = "wakatara";
     repo = "harsh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C3er23ibNCZB1eQSAHPpGBrlJk7DiYD6WTAAEU4JElk=";
+    hash = "sha256-rhaX4gsuRpqkkv6CH5uYmwFF/tahv74oigAJfX5ekFc=";
   };
 
-  vendorHash = "sha256-0Nux4EIYscqem1xAbdj0hAP3MNmSM55pJ3xr/fEd3Ns=";
+  vendorHash = "sha256-Di1ffeofkIviVekCUvfxR8OfPzyyI+bB+qjBujOuCHE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/wakatara/harsh/cmd.version=${finalAttrs.version}"
+  ];
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
@@ -29,6 +36,9 @@ buildGoModule (finalAttrs: {
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "CLI habit tracking for geeks";
     homepage = "https://github.com/wakatara/harsh";
