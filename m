From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib: add new make*Path calls
Date: Sun, 06 May 2018 20:52:30 +0000
Message-ID: <40048.patch.b5dc592c0813@nixpkgs.nixlore.dev>
In-Reply-To: <40048@nixpkgs.nixlore.dev>
References: <40048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40048/commits/b5dc592c08131b45cec06e51e979585904d913a0
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the following to lib/strings.nix:

- makeXdgPath
- makeManPath
- makeInfoPath
---
 lib/default.nix |  3 ++-
 lib/strings.nix | 12 ++++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 60ce01a93cd2..733dc304c564 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -80,7 +80,8 @@ let
     inherit (strings) concatStrings concatMapStrings concatImapStrings
       intersperse concatStringsSep concatMapStringsSep
       concatImapStringsSep makeSearchPath makeSearchPathOutput
-      makeLibraryPath makeBinPath makePerlPath optionalString
+      makeLibraryPath makeBinPath makePerlPath makeManPath makeInfoPath
+      makeXdgPath optionalString
       hasPrefix hasSuffix stringToCharacters stringAsChars escape
       escapeShellArg escapeShellArgs replaceChars lowerChars upperChars
       toLower toUpper addContextFrom splitString removePrefix
diff --git a/lib/strings.nix b/lib/strings.nix
index 61babf0b1aa3..cef8a36872e3 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -126,6 +126,18 @@ rec {
   */
   makePerlPath = makeSearchPathOutput "lib" "lib/perl5/site_perl";
 
+  /* Construct an XDG path. Suitable to use as XDG_DATA_DIRS.
+  */
+  makeXdgPath = makeSearchPathOutput "xdg" "share";
+
+  /* Construct a manual page path. Suitable to use as MANPATH.
+  */
+  makeManPath = makeSearchPathOutput "man" "share/man";
+  
+  /* Construct an info page path. Suitable to use as INFOPATH.
+  */
+  makeInfoPath = makeSearchPathOutput "info" "share/info";
+
   /* Depending on the boolean `cond', return either the given string
      or the empty string. Useful to concatenate against a bigger string.
 
