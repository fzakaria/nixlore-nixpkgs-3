From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] helix: support mitos in the grammar update script
Date: Wed, 21 Oct 2026 09:06:08 +0000
Message-ID: <576743.patch.3825644cf321@nixpkgs.nixlore.dev>
In-Reply-To: <576743@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743/commits/3825644cf3218d4673f4430c2ec2b97ac22853df
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Store the exact grammar name from languages.toml in grammars.json. The
keys replace `_` with `-`, which can't be reversed, but mitos looks up
grammars by their exact name.

Add `--exclude` to leave out grammars that are disabled upstream or can't
be fetched.
---
 pkgs/by-name/he/helix/generate_grammars.py | 21 +++++++++++++++++----
 pkgs/by-name/he/helix/update.sh            | 12 +++++++++++-
 2 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/helix/generate_grammars.py b/pkgs/by-name/he/helix/generate_grammars.py
index 2e5b55ea5f9e..ba0a0bedb73b 100755
--- a/pkgs/by-name/he/helix/generate_grammars.py
+++ b/pkgs/by-name/he/helix/generate_grammars.py
@@ -59,7 +59,7 @@ def parse_languages_toml(toml_path: Path) -> list[Grammar]:
 
         grammars.append(
             Grammar(
-                name=grammar["name"].replace("_", "-"),
+                name=grammar["name"],
                 git_url=source["git"],
                 rev=source["rev"],
                 subpath=source.get("subpath"),
@@ -84,9 +84,11 @@ async def fetch_all_grammars(
         tasks.append((grammar, task))
 
     for grammar, task in tasks:
+        key = grammar.name.replace("_", "-")
         try:
             result = await task
-            results[grammar.name] = {
+            results[key] = {
+                "name": grammar.name,
                 "nurl": result,
                 "subpath": grammar.subpath,
             }
@@ -95,7 +97,7 @@ async def fetch_all_grammars(
         except Exception as e:
             completed += 1
             print(f"[{completed}/{total}] ✗ {grammar.name}: {e}", file=sys.stderr)
-            results[grammar.name] = {"error": str(e)}
+            results[key] = {"error": str(e)}
 
     return results
 
@@ -124,6 +126,13 @@ async def main():
         help=f"number of parallel nurl instances (default: {os.cpu_count()})",
     )
 
+    parser.add_argument(
+        "--exclude",
+        action="append",
+        default=[],
+        help="grammar to leave out, can be repeated",
+    )
+
     args = parser.parse_args()
 
     if not args.languages_toml.exists():
@@ -131,7 +140,11 @@ async def main():
         sys.exit(1)
 
     print(f"Parsing {args.languages_toml}...", file=sys.stderr)
-    grammars = parse_languages_toml(args.languages_toml)
+    grammars = [
+        g
+        for g in parse_languages_toml(args.languages_toml)
+        if g.name not in args.exclude
+    ]
     print(f"Found {len(grammars)} grammars", file=sys.stderr)
 
     print(f"Fetching grammar information ({args.jobs} parallel jobs)...", file=sys.stderr)
diff --git a/pkgs/by-name/he/helix/update.sh b/pkgs/by-name/he/helix/update.sh
index e1b67381d08f..e7887a6cdfa2 100755
--- a/pkgs/by-name/he/helix/update.sh
+++ b/pkgs/by-name/he/helix/update.sh
@@ -5,6 +5,7 @@ set -euo pipefail
 
 SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
 PACKAGE="${1:-helix}"
+GENERATE_ARGS=()
 
 case "$PACKAGE" in
   helix)
@@ -17,6 +18,14 @@ case "$PACKAGE" in
     SOURCE_ATTR="steelix.unwrapped.src.outPath"
     GRAMMARS_JSON="pkgs/by-name/st/steelix/grammars.json"
     ;;
+  mitos)
+    nix-update mitos-unwrapped
+    SOURCE_ATTR="mitos-unwrapped.src.outPath"
+    GRAMMARS_JSON="pkgs/by-name/mi/mitos/grammars.json"
+    # gemini and wren: disabled upstream via use-grammars in languages.toml
+    # sudoers: its repo uses SHA-256 commits, which nurl can't fetch
+    GENERATE_ARGS=(--exclude gemini --exclude wren --exclude sudoers)
+    ;;
   *)
     exit 1
     ;;
@@ -28,7 +37,8 @@ HELIX_SRC=$(nix-instantiate --eval -A "$SOURCE_ATTR" --raw)
 echo "Generating grammars.json..."
 "$SCRIPT_DIR/generate_grammars.py" \
   "$HELIX_SRC/languages.toml" \
-  -o "$GRAMMARS_JSON"
+  -o "$GRAMMARS_JSON" \
+  "${GENERATE_ARGS[@]}"
 
 if [ $? -ne 0 ]; then
   echo "Error: Failed to generate grammars.json" >&2
