From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] t3code: simplify Linux runtime dependencies for URL handling
Date: Mon, 24 Aug 2026 02:05:24 +0000
Message-ID: <555921.patch.e7c5c78d244a@nixpkgs.nixlore.dev>
In-Reply-To: <555921@nixpkgs.nixlore.dev>
References: <555921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555921/commits/e7c5c78d244a75bd1e091f368d5b3f007c6a9401
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 6f409152ceb1..6a3285caa862 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -4,7 +4,6 @@
   callPackage,
   chromium,
   cloudflared,
-  desktop-file-utils,
   symlinkJoin,
   makeBinaryWrapper,
   xdg-utils,
@@ -53,7 +52,8 @@ let
     if browser ? browser then "${browser.browser}/libexec/chromium/chromium" else lib.getExe browser;
 
   runtimePackages =
-    lib.optionals enableAzureDevOps [
+    lib.optionals stdenv.hostPlatform.isLinux [ xdg-utils ]
+    ++ lib.optionals enableAzureDevOps [
       (azure-cli.withExtensions [ azure-cli-extensions.azure-devops ])
     ]
     ++ lib.optionals enableBitbucket [ bitbucket-cli ]
@@ -98,15 +98,6 @@ let
       "--set-default"
       "T3CODE_BROWSER_APPARMOR_PATH"
       browserAppArmorPath
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      "--prefix"
-      "PATH"
-      ":"
-      (lib.makeBinPath [
-        desktop-file-utils
-        xdg-utils
-      ])
     ];
 
 in
