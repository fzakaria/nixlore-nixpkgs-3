From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos-render-docs-redirects: update locations from the renderer's output
Date: Mon, 14 Dec 2026 23:03:26 +0000
Message-ID: <602544.patch.a059c40efc84@nixpkgs.nixlore.dev>
In-Reply-To: <602544@nixpkgs.nixlore.dev>
References: <602544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602544/commits/a059c40efc84027d1d7962b51df2f12fec33bfb8
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos_render_docs_redirects/__init__.py   | 16 +++++
 .../src/tests/test_redirects.py               | 63 +++++++++++++++++++
 2 files changed, 79 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
index d09849ac4866..d833bece8715 100644
--- a/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
+++ b/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
@@ -27,6 +27,15 @@ def move_content(redirects: dict[str, list[str]], identifier: str, path: str) ->
     return redirects
 
 
+def update_locations(redirects: dict[str, list[str]], locations: dict[str, str]) -> dict[str, list[str]]:
+    for identifier, location in locations.items():
+        if identifier not in redirects:
+            redirects = add_content(redirects, identifier, location.split('#')[0])
+        elif redirects[identifier][0] != location:
+            redirects[identifier] = [location] + [l for l in redirects[identifier] if l != location]
+    return redirects
+
+
 def rename_identifier(
     redirects: dict[str, list[str]],
     old_identifier: str,
@@ -77,6 +86,9 @@ def main():
     move_content_cmd.add_argument("identifier", type=str)
     move_content_cmd.add_argument("path", type=str)
 
+    commands.add_parser("update-locations",
+                        help='Read a locations map from stdin and update the redirects file.')
+
     rename_id_cmd = commands.add_parser("rename-identifier")
     rename_id_cmd.add_argument("old_identifier", type=str)
     rename_id_cmd.add_argument("new_identifier", type=str)
@@ -99,6 +111,9 @@ def main():
             redirects = move_content(redirects, args.identifier, args.path)
             print(f"Moved '{args.identifier}' to the new path: {args.path}")
 
+        elif args.command == "update-locations":
+            redirects = update_locations(redirects, json.load(sys.stdin))
+
         elif args.command == "rename-identifier":
             redirects = rename_identifier(redirects, args.old_identifier, args.new_identifier)
             print(f"Renamed identifier from {args.old_identifier} to {args.new_identifier}")
@@ -108,6 +123,7 @@ def main():
             print(f"Redirect from '{args.identifier}' to '{args.target_identifier}' added.")
     except Exception as error:
         print(error, file=sys.stderr)
+        sys.exit(1)
     else:
         with open(args.file, "w") as file:
             json.dump(redirects, file, indent=2)
diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/tests/test_redirects.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/tests/test_redirects.py
index ae648d5e26c9..0cef010e7245 100644
--- a/pkgs/by-name/ni/nixos-render-docs-redirects/src/tests/test_redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs-redirects/src/tests/test_redirects.py
@@ -1,9 +1,11 @@
+import copy
 import unittest
 from nixos_render_docs_redirects import (
     add_content,
     move_content,
     rename_identifier,
     remove_and_redirect,
+    update_locations,
     IdentifierExists,
     IdentifierNotFound,
 )
@@ -28,6 +30,67 @@ class RedirectsTestCase(unittest.TestCase):
             add_content(result, "foo", "another/path.html")
 
 
+    def test_update_locations(self):
+        initial_redirects = {
+            "back-to-previous-page": [
+                "b.html#back-to-previous-page",
+                "a.html#back-to-previous-page",
+            ],
+            "moved-to-other-page": [
+                "a.html#moved-to-other-page",
+            ],
+            "removed-from-source": [
+                "a.html#removed-from-source",
+            ],
+            "unchanged": [
+                "a.html#unchanged",
+            ],
+        }
+        locations = {
+            "back-to-previous-page": "a.html#back-to-previous-page",
+            "moved-to-other-page": "b.html#moved-to-other-page",
+            "new": "b.html#new",
+            "unchanged": "a.html#unchanged",
+        }
+        final_redirects = {
+            "back-to-previous-page": [
+                "a.html#back-to-previous-page",
+                "b.html#back-to-previous-page",
+            ],
+            "moved-to-other-page": [
+                "b.html#moved-to-other-page",
+                "a.html#moved-to-other-page",
+            ],
+            "new": [
+                "b.html#new",
+            ],
+            "removed-from-source": [
+                "a.html#removed-from-source",
+            ],
+            "unchanged": [
+                "a.html#unchanged",
+            ],
+        }
+
+        result = update_locations(initial_redirects, locations)
+        self.assertEqual(list(result.items()), list(final_redirects.items()))
+
+    def test_update_locations_after_rename(self):
+        initial_redirects = {
+            "old-name": [
+                "page.html#old-name",
+                "previous-page.html#old-name",
+            ],
+        }
+        locations = {
+            "new-name": "page.html#new-name",
+        }
+
+        updated = update_locations(copy.deepcopy(initial_redirects), locations)
+        repaired = remove_and_redirect(updated, "old-name", "new-name")
+        renamed = rename_identifier(copy.deepcopy(initial_redirects), "old-name", "new-name")
+        self.assertEqual(list(repaired.items()), list(renamed.items()))
+
     def test_move_content(self):
         initial_redirects = {
             "foo": ["path/to/foo.html#foo"],
