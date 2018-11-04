From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-with-extensions: fix insiders build
Date: Sun, 04 Nov 2018 01:37:21 +0000
Message-ID: <49717.patch.a556eaafe7b5@nixpkgs.nixlore.dev>
In-Reply-To: <49717@nixpkgs.nixlore.dev>
References: <49717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49717/commits/a556eaafe7b5c912a266ce5a16329f424a449efa
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/with-extensions.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
index 5535d9ab1128..5714b575032e 100644
--- a/pkgs/applications/editors/vscode/with-extensions.nix
+++ b/pkgs/applications/editors/vscode/with-extensions.nix
@@ -51,7 +51,7 @@ let
     paths = vscodeExtensions;
   };
 
-  wrappedExeName = "code";
+  wrappedExeName = builtins.substring 2 (builtins.stringLength wrappedPkgName) wrappedPkgName;
   exeName = wrappedExeName;
 
   wrapperExeFile = writeScript "${exeName}" ''
@@ -75,7 +75,7 @@ runCommand "${wrappedPkgName}-with-extensions-${wrappedPkgVersion}" {
   mkdir -p "$out/share/applications"
   mkdir -p "$out/share/pixmaps"
 
-  ln -sT "${vscode}/share/applications/code.desktop" "$out/share/applications/code.desktop"
+  ln -sT "${vscode}/share/applications/${wrappedExeName}.desktop" "$out/share/applications/${exeName}.desktop"
   ln -sT "${vscode}/share/pixmaps/code.png" "$out/share/pixmaps/code.png"
   ${if [] == vscodeExtensions
     then ''
