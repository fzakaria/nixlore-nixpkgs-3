From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib: add escapeUriSegment
Date: Sat, 17 Nov 2018 11:47:02 +0000
Message-ID: <50492.patch.46dca0121474@nixpkgs.nixlore.dev>
In-Reply-To: <50492@nixpkgs.nixlore.dev>
References: <50492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50492/commits/46dca0121474275d539021f2fd2ebe86bfea3278
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix |  2 +-
 lib/strings.nix | 17 +++++++++++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index d7a05fec8338..337aff488e70 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -82,7 +82,7 @@ let
       concatImapStringsSep makeSearchPath makeSearchPathOutput
       makeLibraryPath makeBinPath makePerlPath makeFullPerlPath optionalString
       hasPrefix hasSuffix stringToCharacters stringAsChars escape
-      escapeShellArg escapeShellArgs replaceChars lowerChars
+      escapeShellArg escapeShellArgs escapeUriSegment replaceChars lowerChars
       upperChars toLower toUpper addContextFrom splitString
       removePrefix removeSuffix versionOlder versionAtLeast getVersion
       nameFromURL enableFeature enableFeatureAs withFeature
diff --git a/lib/strings.nix b/lib/strings.nix
index 4d7fa1e774d5..8158e4e56d81 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -315,6 +315,23 @@ rec {
   */
   escapeNixString = s: escape ["$"] (builtins.toJSON s);
 
+  /* Encode string for safe use in URI segments
+
+     https://en.wikipedia.org/wiki/Percent-encoding
+
+     Type: string -> string
+
+     Example:
+       escapeUriSegment "foo/bar?baz=qux&quux=quuz#corge"
+       => "foo%2Fbar%3Fbaz%3Dqux%26quux%3Dquuz%23corge"
+  */
+  escapeUriSegment = arg:
+    let
+      raw = [ "%" "!" "#" "$" "&" "'" "(" ")" "*" "+" "," "/" ":" ";" "=" "?" "@" "[" "]" ];
+      encoded = [ "%%" "%21" "%23" "%24" "%26" "%27" "%28" "%29" "%2A" "%2B" "%2C" "%2F" "%3A" "%3B" "%3D" "%3F" "%40" "%5B" "%5D" ];
+    in
+      replaceStrings raw encoded (toString arg);
+
   # Obsolete - use replaceStrings instead.
   replaceChars = builtins.replaceStrings or (
     del: new: s:
