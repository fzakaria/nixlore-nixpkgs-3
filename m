From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixpkgs.lib: Add escapeNixString
Date: Fri, 09 Feb 2018 12:25:08 +0000
Message-ID: <34760.patch.2c5e616b58e3@nixpkgs.nixlore.dev>
In-Reply-To: <34760@nixpkgs.nixlore.dev>
References: <34760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34760/commits/2c5e616b58e37a59c0743cece3305005b4ccbf76
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6281eb123bcdefcaebbd973600f4d33772012025)
---
 lib/strings.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/lib/strings.nix b/lib/strings.nix
index aca9ef45e615..9cbd1494a2b5 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -219,6 +219,14 @@ rec {
   */
   escapeShellArgs = concatMapStringsSep " " escapeShellArg;
 
+  /* Turn a string into a Nix expression representing that string
+
+     Example:
+       escapeNixString "hello\${}\n"
+       => "\"hello\\\${}\\n\""
+  */
+  escapeNixString = s: escape ["$"] (builtins.toJSON s);
+
   /* Obsolete - use replaceStrings instead. */
   replaceChars = builtins.replaceStrings or (
     del: new: s:
