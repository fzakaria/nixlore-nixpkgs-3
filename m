From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib: add recurseIntoAttrs
Date: Mon, 19 Nov 2018 20:08:06 +0000
Message-ID: <50776.patch.8994c4bd9268@nixpkgs.nixlore.dev>
In-Reply-To: <50776@nixpkgs.nixlore.dev>
References: <50776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50776/commits/8994c4bd9268c3ec3c3c1429c2fc6542495d7046
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix | 2 +-
 lib/meta.nix    | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index d7a05fec8338..37117bb2caed 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -95,7 +95,7 @@ let
       makeScope;
     inherit (meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset lowPrio lowPrioSet hiPrio
-      hiPrioSet;
+      hiPrioSet recurseIntoAttrs;
     inherit (sources) pathType pathIsDirectory cleanSourceFilter
       cleanSource sourceByRegex sourceFilesBySuffices
       commitIdFromGitRepo cleanSourceWith pathHasContext
diff --git a/lib/meta.nix b/lib/meta.nix
index 199030c103af..487c78fbc3b3 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -86,4 +86,9 @@ rec {
         then { system = elem; }
         else { parsed = elem; };
     in lib.matchAttrs pattern platform;
+
+  # Applying this to an attribute set will cause nix-env to look
+  # inside the set for derivations.
+  recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
+
 }
