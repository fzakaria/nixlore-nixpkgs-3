From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixos/activation: no output for empty snippets
Date: Wed, 10 Jul 2019 17:48:30 +0000
Message-ID: <64594.patch.04da25cd20da@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594/commits/04da25cd20da2a9aea032e57eb80648e55de8cc6
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several empty snippets in a standard configuration. They are
present only for backward compatibility with other snippets which may
have declared dependencies on them.

This patch eliminates the per-snippet boilerplate for empty snippets.
If, someday, we get to the point where there are no non-empty activation
snippets, then this will lead to an empty string where the snippets used
to be.

Note that I didn't want newlines inserted where empty scripts used to be
either, so rather than using textClosureMap with its built-in "\n"
separators, I switched to using the underlying textClosureList, and
adding an extra newline only for non-empty snippets.
---
 nixos/modules/system/activation/activation-script.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index a75a3f205571..25d4d2a77fb9 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -8,7 +8,7 @@ let
   sortSnippets = set: let withHeadlines = mapAttrs (a: v:
     let entry = if isString v then noDepEntry v else v;
     in entry // {
-    text = ''
+    text = optionalString (entry.text != "") ''
       #### Activation script snippet ${a}:
       _localstatus=0
       ${entry.text}
@@ -16,8 +16,9 @@ let
       if (( _localstatus > 0 )); then
         printf "Activation script snippet '%s' failed (%s)\n" "${a}" "$_localstatus"
       fi
+
     '';
-  }) set; in textClosureMap id (withHeadlines) (attrNames withHeadlines);
+  }) set; in concatStrings (textClosureList withHeadlines (attrNames withHeadlines));
 
   path = with pkgs; map getBin
     [ coreutils
