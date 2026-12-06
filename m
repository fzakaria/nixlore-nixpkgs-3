From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nezha: 2.12.1 -> 2.15.1
Date: Sun, 06 Dec 2026 06:03:07 +0000
Message-ID: <598215.patch.ff420f1cf71d@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215/commits/ff420f1cf71d9ac68b3ef6493f363d38910ef306
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4 Helium
Assisted-by: pi (GPT-6.3 Astra)
---
 pkgs/by-name/ne/nezha/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
index be30119385a8..f50b411e26f3 100644
--- a/pkgs/by-name/ne/nezha/package.nix
+++ b/pkgs/by-name/ne/nezha/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   go-swag,
   versionCheckHook,
+  unzip,
   dbip-country-lite,
   formats,
   nix-update-script,
@@ -49,13 +50,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "nezha";
-  version = "2.12.1";
+  version = "2.15.1";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "nezha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nSIdEF+1LJ7qJ8zyR1OeHX1rVkzlb0YiKhRSnr0UAAA=";
+    hash = "sha256-/TZvVbGVMjTwkcDHfpat15Vjyu93QvHimFYoW+i7wC0=";
   };
 
   proxyVendor = true;
@@ -95,7 +96,7 @@ buildGoModule (finalAttrs: {
     GOROOT=''${GOROOT-$(go env GOROOT)} swag init --pd -d cmd/dashboard -g main.go -o cmd/dashboard/docs
   '';
 
-  vendorHash = "sha256-eZshu/Q9kyqlPrwA+y0ixaWerBl3JbgqQPmEbsSErZM=";
+  vendorHash = "sha256-A5lfk6xNi2jeZrFjwQ2oF4D7QmsB9WcMxwogPm+Dwow=";
 
   ldflags = [
     "-s"
@@ -103,7 +104,11 @@ buildGoModule (finalAttrs: {
   ];
 
   __darwinAllowLocalNetworking = true; # TestOptionalAuth_PATWithoutScopeIsDenied
-  checkFlags = "-skip=^TestSplitDomainSOA$";
+  nativeCheckInputs = [ unzip ];
+  checkFlags = [
+    # TestBuiltInFrontendTemplatesPinArchiveSHA256 expects dist.zip sha256s, whereas nixpkgs embeds Nix-built themes
+    "-skip=^TestSplitDomainSOA$|^TestBuiltInFrontendTemplatesPinArchiveSHA256$"
+  ];
 
   postInstall = ''
     mv $out/bin/dashboard $out/bin/nezha
