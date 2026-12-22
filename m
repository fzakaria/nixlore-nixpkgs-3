From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ipatool: 2.8.1 -> 2.8.3
Date: Tue, 22 Dec 2026 16:39:33 +0000
Message-ID: <606023.patch.68862d780684@nixpkgs.nixlore.dev>
In-Reply-To: <606023@nixpkgs.nixlore.dev>
References: <606023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606023/commits/68862d7806848b2d8079308f90fdc6259035d1fd
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/ip/ipatool/package.nix | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ip/ipatool/package.nix b/pkgs/by-name/ip/ipatool/package.nix
index a993ec5d76cd..6c91f4a20c07 100644
--- a/pkgs/by-name/ip/ipatool/package.nix
+++ b/pkgs/by-name/ip/ipatool/package.nix
@@ -3,24 +3,23 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
-  testers,
-  ipatool,
+  versionCheckHook,
   writableTmpDirAsHomeHook,
   installShellFiles,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "ipatool";
-  version = "2.8.1";
+  version = "2.8.3";
 
   src = fetchFromGitHub {
     owner = "majd";
     repo = "ipatool";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-CDDa2QnbXa9RAvjBVmaccKgpq46Ed3LC+ToRjZxhHmY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1yG0mN9SY/pDzolPne3MuZA0IDnRcUdC3LiRb0VyLzc=";
   };
 
-  vendorHash = "sha256-Fb5Zufd/K8a0why62V8ShQR65P/FefRFfde5tYVB4JQ=";
+  vendorHash = "sha256-2gaIwZ592eu0qGIz1bRoiN6r5r9VqrJSrYkt7K+Swbk=";
 
   # Fixes "import lookup disabled by -mod=vendor" for onepassword-sdk-go on macOS
   proxyVendor = true;
@@ -51,14 +50,10 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/ipatool completion zsh)
   '';
 
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      inherit (finalAttrs) version;
-      package = ipatool;
-      command = "ipatool --version";
-    };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Command-line tool that allows searching and downloading app packages (known as ipa files) from the iOS App Store";
