From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envdiff: 0.2.1 -> 1.1.0
Date: Mon, 28 Dec 2026 13:26:45 +0000
Message-ID: <608479.patch.db3710190a64@nixpkgs.nixlore.dev>
In-Reply-To: <608479@nixpkgs.nixlore.dev>
References: <608479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608479/commits/db3710190a64146c50df9731dea7884bb6381a10
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envdiff/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/en/envdiff/package.nix b/pkgs/by-name/en/envdiff/package.nix
index 7bff10a821c7..4d2077bc0bc2 100644
--- a/pkgs/by-name/en/envdiff/package.nix
+++ b/pkgs/by-name/en/envdiff/package.nix
@@ -6,11 +6,12 @@
   nix-update-script,
   versionCheckHook,
   installShellFiles,
+  installAgentSkills,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "envdiff";
-  version = "0.2.1";
+  version = "1.1.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "GBerghoff";
     repo = "envdiff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0XOUk9C5xOM+4530HoU43yfAnSW/Uw1MMln8DJI/fWc=";
+    hash = "sha256-qCqINti4fzChHbJY3AtjYaOJEOEJiLBCzTnSqoAb53g=";
   };
 
-  vendorHash = "sha256-FQBp6kd/rOKdfleOrfW/gEbyTjGQhdDKhkFvLFFqyq0=";
+  vendorHash = "sha256-PbfqBThOKDTsfU/mAPWbp10Vspzn5wLsU2YkMKFi19Q=";
 
   ldflags = [
     "-s"
@@ -34,7 +35,10 @@ buildGoModule (finalAttrs: {
     "-skip=^TestSystemCollector_Collect$"
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    installAgentSkills
+  ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd envdiff \
