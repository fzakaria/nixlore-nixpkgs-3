From: "Camilo Vera" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glab: 1.140.0 -> 1.141.0
Date: Sat, 26 Dec 2026 23:55:47 +0000
Message-ID: <607817.patch.a1f86ac1a4cc@nixpkgs.nixlore.dev>
In-Reply-To: <607817@nixpkgs.nixlore.dev>
References: <607817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607817/commits/a1f86ac1a4cc4c7cddf3d506efe178a39d82bffd
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glab/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index 555502b683d7..3cf117077f0c 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -13,7 +13,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "glab";
-  version = "1.140.0";
+  version = "1.141.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGo127Module (finalAttrs: {
     owner = "gitlab-org";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ig9ywRoOcC/aohEETfJcsfpt7a/KYQWZHRlZPipJtgM=";
+    hash = "sha256-ITOJFCUxfstoZGp+9v38ZlsrtLUHep0xPbNl0hmnagM=";
   };
 
-  vendorHash = "sha256-ytUdDONslF/rI276VStE0SpOS7goEvKSE5GNDMhF98s=";
+  vendorHash = "sha256-efL4BESrsDWz9vBEb0xV15aMOlIdYiYKQ+stEfVPCAw=";
 
   ldflags = [
     "-s"
@@ -33,6 +33,8 @@ buildGo127Module (finalAttrs: {
     "-X main.commit=${finalAttrs.src.rev}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeBuildInputs = [
     installShellFiles
     makeBinaryWrapper
