From: "Hamish Hutchings" <moredhel@aoeu.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: patch .desktop file to use absolute files.
Date: Wed, 06 Mar 2019 12:58:34 +0000
Message-ID: <56952.patch.6e3dec8fdd85@nixpkgs.nixlore.dev>
In-Reply-To: <56952@nixpkgs.nixlore.dev>
References: <56952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56952/commits/6e3dec8fdd857ead3dd9b96d0f1bc07260313a35
X-GitHub-Login: moredhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix to work with Crostini
---
 pkgs/applications/editors/vscode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
index 78d7d96d3961..c34da8e057ec 100644
--- a/pkgs/applications/editors/vscode/default.nix
+++ b/pkgs/applications/editors/vscode/default.nix
@@ -44,7 +44,7 @@ in
       desktopName = longName;
       comment = "Code Editing. Redefined.";
       genericName = "Text Editor";
-      exec = executableName;
+      exec = "@out@/bin/${executableName}";
       icon = "@out@/share/pixmaps/code.png";
       startupNotify = "true";
       categories = "Utility;TextEditor;Development;IDE;";
@@ -56,7 +56,7 @@ in
 
         [Desktop Action new-empty-window]
         Name=New Empty Window
-        Exec=${executableName} --new-window %F
+        Exec=@out@/bin/${executableName} --new-window %F
         Icon=@out@/share/pixmaps/code.png
       '';
     };
