From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] verapdf: 1.30.2 -> 1.30.4
Date: Wed, 30 Dec 2026 15:14:31 +0000
Message-ID: <609468.patch.7e80ee0d5e16@nixpkgs.nixlore.dev>
In-Reply-To: <609468@nixpkgs.nixlore.dev>
References: <609468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609468/commits/7e80ee0d5e169ccfcc20a7d4d7a9b316a6f1e5f9
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/veraPDF/veraPDF-library/releases/tag/v1.30.4
---
 pkgs/by-name/ve/verapdf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/verapdf/package.nix b/pkgs/by-name/ve/verapdf/package.nix
index 60ae475a0d7d..5d2dc40cb71e 100644
--- a/pkgs/by-name/ve/verapdf/package.nix
+++ b/pkgs/by-name/ve/verapdf/package.nix
@@ -13,7 +13,7 @@
 }:
 maven.buildMavenPackage rec {
   pname = "verapdf" + lib.optionalString (withGui && !withCli) "-gui";
-  version = "1.30.2";
+  version = "1.30.4";
   __structuredAttrs = true;
 
   mvnParameters =
@@ -32,12 +32,12 @@ maven.buildMavenPackage rec {
     owner = "veraPDF";
     repo = "veraPDF-apps";
     tag = "v${version}";
-    hash = "sha256-gYSHo0QLDlBNgDi5GFYsT+D2Toud754iAgRxXEQXPhI=";
+    hash = "sha256-khNdy1hgxLH4Onehb0YBBk1hW5vLdkGuBLu7A7ZowCI=";
   };
 
   patches = [ ./stable-maven-plugins.patch ];
 
-  mvnHash = "sha256-Go5+7AtLkGkrympN6jNkc8zQcktyBhRNaOZpHOSBsgE=";
+  mvnHash = "sha256-GbqpRNb5ufuP9x1MBte/J3yf818QYN/+q7yCfA7Ax9U=";
 
   strictDeps = true;
 
