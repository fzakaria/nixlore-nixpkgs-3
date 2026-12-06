From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nezha: 2.12.1 -> 2.12.2
Date: Sun, 06 Dec 2026 06:03:06 +0000
Message-ID: <598215.patch.636374c2b8e0@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215/commits/636374c2b8e0f12d7dd53c198f06171d61260245
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (Gemini 4 Hydrogen)
---
 pkgs/by-name/ne/nezha/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
index be30119385a8..972f89fc0e6e 100644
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
+  version = "2.12.2";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "nezha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nSIdEF+1LJ7qJ8zyR1OeHX1rVkzlb0YiKhRSnr0UAAA=";
+    hash = "sha256-2jYDCSu+YpHSKDiF5tgAl40SfQNbQLXE/rhwgoixUXs=";
   };
 
   proxyVendor = true;
@@ -95,7 +96,7 @@ buildGoModule (finalAttrs: {
     GOROOT=''${GOROOT-$(go env GOROOT)} swag init --pd -d cmd/dashboard -g main.go -o cmd/dashboard/docs
   '';
 
-  vendorHash = "sha256-eZshu/Q9kyqlPrwA+y0ixaWerBl3JbgqQPmEbsSErZM=";
+  vendorHash = "sha256-xwsXtnK6V8h4EJuZtlCYaHIvz7S8s5NianbW3TUNbF4=";
 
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
