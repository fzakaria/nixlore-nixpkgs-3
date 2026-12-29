From: "Saverio Guzzo" <saveriog@spotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioskeley-mono: v2.1.0 -> v2.2.0
Date: Tue, 29 Dec 2026 21:44:53 +0000
Message-ID: <609143.patch.47ed693ce31d@nixpkgs.nixlore.dev>
In-Reply-To: <609143@nixpkgs.nixlore.dev>
References: <609143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609143/commits/47ed693ce31daac89d014b8ac3b93c13c0fdcdad
X-GitHub-Login: saveriogzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ahatem/IoskeleyMono/releases/tag/v2.2.0

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/data/fonts/ioskeley-mono/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/data/fonts/ioskeley-mono/default.nix b/pkgs/data/fonts/ioskeley-mono/default.nix
index 675f037b1075..05a484ccaef4 100644
--- a/pkgs/data/fonts/ioskeley-mono/default.nix
+++ b/pkgs/data/fonts/ioskeley-mono/default.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "v2.1.0";
+  version = "2.2.0";
 
   mkFont =
     {
@@ -34,7 +34,7 @@ let
       inherit pname version;
 
       src = fetchzip {
-        url = "https://github.com/ahatem/IoskeleyMono/releases/download/${version}/${fileName}";
+        url = "https://github.com/ahatem/IoskeleyMono/releases/download/v${version}/${fileName}";
         stripRoot = false;
         inherit hash;
       };
@@ -57,38 +57,38 @@ in
 {
   # Standard
   standard = mkFont {
-    hash = "sha256-1WGAPwbfSG3fpssUTnHCTVI8eKNHSHWHdfdq4JUQ9ls=";
+    hash = "sha256-kZjfHO6jgTxvoO8IY1vbVOfwfyOK+G7yMvBHAbWQJTA=";
   };
 
   # Term
   term = mkFont {
     variant = "Term";
-    hash = "sha256-Ei6cRAMC9C62X8coHsTMvfPZfloiUp+A4HeT89df3pk=";
+    hash = "sha256-YBEV7pIOzc0zbmjnAEL0EXJ1/X0J/BOBsIyP3lP484A=";
   };
 
   # Term Nerd Font
   term-nf = mkFont {
     variant = "Term";
     isNF = true;
-    hash = "sha256-joAhNADErBErDqTrNelJ0ulGZCN/OUZ1SMYyU++7l6U=";
+    hash = "sha256-5rEQuzmTEW35FxGdPCnqtZGzdXltxQVdRp2F6LAMI74=";
   };
 
   # NL
   nl = mkFont {
     variant = "NL";
-    hash = "sha256-3zqO7W23Zcdz7L8cO0A8oAH0PQqYUNwKiKnAmN/Ja8s=";
+    hash = "sha256-hENSJWqYBRhISIxTs5+fff1mzMbBhCZcdkzn3hqOoC4=";
   };
 
   # NL Nerd Font
   nl-nf = mkFont {
     variant = "NL";
     isNF = true;
-    hash = "sha256-3eTVqMlLx/AF3aoTbQ68Qzhr5nQzWIKt4HWZZsH2yE0=";
+    hash = "sha256-liQriPHtNy0gPDNu6sw2cO3MrMy9aDAa5Qj7beNMuns=";
   };
 
   # Nerd Font Standard
   nf = mkFont {
     isNF = true;
-    hash = "sha256-b0mqhLeDT+uYPYiOKB+cxc5M1TtFkICKAmlcmW3IjDg=";
+    hash = "sha256-58wKG9DnaGKBdqjhue3hd9QEIHTBB6u4vExKCFKTt5g=";
   };
 }
