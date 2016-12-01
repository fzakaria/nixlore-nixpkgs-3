From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] module system: better option pretty-printing (add quotes when necessary)
Date: Thu, 01 Dec 2016 16:42:58 +0000
Message-ID: <20839.patch.7650874cf59c@nixpkgs.nixlore.dev>
In-Reply-To: <20839@nixpkgs.nixlore.dev>
References: <20839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20839/commits/7650874cf59c414524b6c3e53880c0c4488ea45d
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/18764
---
 lib/options.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index 9446eca36778..e5000a6877c9 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -127,7 +127,16 @@ rec {
 
 
   /* Helper functions. */
-  showOption = concatStringsSep ".";
+  showOption =
+  let
+    # adds qoutes when string isn't valid nix identifier
+    # https://github.com/NixOS/nix/blob/a5e761dddb6b090b233aebe29dc30ebfbc058dab/src/libexpr/lexer.l#L87
+    quotesWhenNeeded = x:
+      if builtins.match ''[a-zA-Z\_][a-zA-Z0-9\_\'\-]*'' x != null
+        then x
+        else "\"" + (lib.escape [ "\"" ] x) + "\"";
+  in concatMapStringsSep "." quotesWhenNeeded;
+
   showFiles = files: concatStringsSep " and " (map (f: "`${f}'") files);
   unknownModule = "<unknown-file>";
 
