From: "PeHeReBe" <54329944+PeHeReBe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode: 1.150.0 -> 1.151.0 and drop linux-armhf support
Date: Wed, 16 Dec 2026 11:24:35 +0000
Message-ID: <603157.patch.cc50a64c2066@nixpkgs.nixlore.dev>
In-Reply-To: <603157@nixpkgs.nixlore.dev>
References: <603157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603157/commits/cc50a64c206698da61d77998e7edb9491dcfae8a
X-GitHub-Login: PeHeReBe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Visual Studio Code from 1.150.0 to 1.151.0

Breaking change: Drop 32-bit armv7l-linux support because Microsoft no longer provides Linux ARMHF builds.
https://code.visualstudio.com/updates/v1_151#_deprecated-features-and-settings

Changelog: https://code.visualstudio.com/updates/v1_151

The ARMHF platform removal is necessary because the upstream download URL returns HTTP 404.
See: https://update.code.visualstudio.com/api/versions/1.151.0/linux-armhf/stable
---
 pkgs/applications/editors/vscode/vscode.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 8213d855508e..41c0386b25bb 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -26,7 +26,6 @@ let
       x86_64-linux = "linux-x64";
       aarch64-linux = "linux-arm64";
       aarch64-darwin = "darwin-arm64";
-      armv7l-linux = "linux-armhf";
     }
     .${system} or throwSystem;
 
@@ -34,16 +33,15 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-7smy/vfyAuqWTCn0rSegkl9ZgOS5kyIHplVc2HVmEQU=";
-      aarch64-linux = "sha256-Wro8LRO+NwDwtp4zRo1jub6OzNHiO1t9TcsxYjibGFg=";
-      aarch64-darwin = "sha256-MakN3v5oqV62Fkqm406fy/Vlyg/VAPkTX8hWKf8aijM=";
-      armv7l-linux = "sha256-JEiDAL4bAFehxjGnOZHg2q3yqHKud/Xk3R2hJPzP62U=";
-    }
+      x86_64-linux = "sha256-zkYNI8HlVsnxQDDBn70FbKAiTxAowFuIM/zZkzRy6sI=";
+      aarch64-linux = "sha256-5B9AaqcpSIIpTcGpHy5S+wiC5W9jKhLoxcZP4A7oz9o=";
+      aarch64-darwin = "sha256-jJiVF6O0jo524nJlyCv+N7SBeRmqZ9YwOqWg51MaZiQ=";
+      }
     .${system} or throwSystem;
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.150.0";
+  version = "1.151.0";
 
   # The update server (update.code.visualstudio.com) expects the version path
   # segment in X.Y.Z form, so we normalize X.Y to X.Y.0 (e.g. "1.110" → "1.110.0").
@@ -51,7 +49,7 @@ let
   downloadVersion = lib.versions.pad 3 version;
 
   # This is used for VS Code - Remote SSH test
-  rev = "c1c08d4bc39acf595a956a93846b9cd257d466af";
+  rev = "b0a88f1ae0e77a6c2f8c67a67ff4f514ab307a97";
   longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
 in
 buildVscode {
@@ -85,7 +83,7 @@ buildVscode {
     src = fetchurl {
       name = "vscode-server-${rev}.tar.gz";
       url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
-      hash = "sha256-6XgNoOUxh7dUkIUCw8ugGNmyVswk64bfYQeZxlnWaVo=";
+      hash = "sha256-b1UyCAEKV9a6gTDe2ZxCEzeXGLf+DoeyiZ+FmEQmIEE=";
     };
     stdenv = stdenvNoCC;
   };
@@ -137,7 +135,6 @@ buildVscode {
       "x86_64-linux"
       "aarch64-darwin"
       "aarch64-linux"
-      "armv7l-linux"
     ];
   };
 }
