From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.151.0 -> 1.151.1
Date: Thu, 24 Dec 2026 08:23:32 +0000
Message-ID: <606816.patch.ac39de620e5e@nixpkgs.nixlore.dev>
In-Reply-To: <606816@nixpkgs.nixlore.dev>
References: <606816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606816/commits/ac39de620e5e8684f07e2a88b85c1ac36b228ca1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index db51cecc89fb..bc58d80c33c3 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -33,15 +33,15 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-zkYNI8HlVsnxQDDBn70FbKAiTxAowFuIM/zZkzRy6sI=";
-      aarch64-linux = "sha256-5B9AaqcpSIIpTcGpHy5S+wiC5W9jKhLoxcZP4A7oz9o=";
-      aarch64-darwin = "sha256-jJiVF6O0jo524nJlyCv+N7SBeRmqZ9YwOqWg51MaZiQ=";
+      x86_64-linux = "sha256-wd64d5SO0vxiRe0CKHHpZcdRETh8p6N5AGAI1ThuglU=";
+      aarch64-linux = "sha256-KbOhP7HnMGAjMMlkBql6OvtX+VyexdIOn7WazUtjlAQ=";
+      aarch64-darwin = "sha256-yAKuf2FdNj61wbfmlhi4q/XXQjvmz1E5ZgVEMaAY5kM=";
     }
     .${system} or throwSystem;
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.151.0";
+  version = "1.151.1";
 
   # The update server (update.code.visualstudio.com) expects the version path
   # segment in X.Y.Z form, so we normalize X.Y to X.Y.0 (e.g. "1.110" → "1.110.0").
@@ -49,7 +49,7 @@ let
   downloadVersion = lib.versions.pad 3 version;
 
   # This is used for VS Code - Remote SSH test
-  rev = "b0a88f1ae0e77a6c2f8c67a67ff4f514ab307a97";
+  rev = "5333c1dd678257d8b3d71cbd683e0923ad2d3d0d";
   longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
 in
 buildVscode {
@@ -83,7 +83,7 @@ buildVscode {
     src = fetchurl {
       name = "vscode-server-${rev}.tar.gz";
       url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
-      hash = "sha256-b1UyCAEKV9a6gTDe2ZxCEzeXGLf+DoeyiZ+FmEQmIEE=";
+      hash = "sha256-YxGDVNuM7xRUlSNitfaN+q6xLInWZ4sNU9cDiEx1Wpg=";
     };
     stdenv = stdenvNoCC;
   };
