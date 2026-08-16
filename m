From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib.options: document optionToDoc annotations and visibility
Date: Sun, 16 Aug 2026 16:10:59 +0000
Message-ID: <553364.patch.ae62d81c218e@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/ae62d81c218e2c5aa4515e3af6bfdca86abac90f
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816161059.zUSo4dH1tZgdaJE4xk4aoZTSFxKC6yohg5E6jfXOHgI@z>

---
 lib/options.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index f0d36904217c..5aa06f5bbd91 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -929,9 +929,20 @@ rec {
 
     `xExtensions` (optional, default `true`)
 
-    : When `true`, Nix-specific annotations are prefixed with `x-` (`x-nixType`, `x-defaultText`,
-      `x-declarations`, etc.) following OpenAPI extension conventions.
-      When `false`, bare attribute names are used.
+    : When `true`, Nix-specific annotations are prefixed with `x-` following OpenAPI
+      extension conventions. When `false`, bare attribute names are used.
+
+      Emitted annotations (matching `optionAttrSetToDocList`):
+      - `nixType`: original Nix type description (docs, search, IDEs).
+      - `declarations`: source files declaring the option (docs, jump-to-definition).
+      - `internal`: whether the option is internal (filtering in docs/forms).
+      - `visible`: option visibility (`false` for `false`/`"transparent"`, `true` otherwise;
+        note that all options are still emitted in `properties`/`required`, and only
+        sub-option traversal is skipped when `visible` is `false` or `"shallow"`).
+      - `readOnly`: Nix set-once constraint (not JSON Schema's non-editable `readOnly`).
+      - `defaultText` / `example`: rendered Nix value or `literalExpression`/`literalMD`
+        attrset (docs, highlighting, Markdown rendering).
+      - `relatedPackages`: package metadata when set (docs, search).
 
     `options`
 
