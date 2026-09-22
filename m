From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-render-docs: print nav group label without index page
Date: Tue, 22 Sep 2026 14:36:02 +0000
Message-ID: <565872.patch.2022b03ea5ba@nixpkgs.nixlore.dev>
In-Reply-To: <565872@nixpkgs.nixlore.dev>
References: <565872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565872/commits/2022b03ea5baaa1126f1a2eac62d7cb8223d93a1
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (Claude Opus 5.5)
---
 .../src/nixos_render_docs/manual.py           | 11 ++++++
 .../src/tests/test_manual.py                  | 36 +++++++++++++++----
 2 files changed, 41 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index cd59313bf768..cc1832e2e549 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -591,6 +591,13 @@ document.addEventListener("DOMContentLoaded", createObserver);
         else:
             inner = outer
         in_dir = self._in_dir
+        # a group without an index page prints its label as a heading.
+        # the heading has no id, so it is no link target and no sidebar entry.
+        if (label := token.meta.get('nav-heading')) is not None:
+            inner.append(
+                '<div class="page"><div class="titlepage"><div><div>'
+                f'<h2 class="title">{html.escape(label)}</h2>'
+                '</div></div></div></div>')
         for included, path in fragments:
             try:
                 self._in_dir = (in_dir / path).parent
@@ -857,6 +864,10 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
         group.meta['nav-label'] = node.label
         if node.id is not None:
             group.meta['nav-id'] = node.id
+        # the 'index' child is the heading page of the group.
+        # without it the renderer prints the label as the heading.
+        if not any(isinstance(c, ConfigLeaf) and c.id == 'index' for c in node.children):
+            group.meta['nav-heading'] = node.label
 
         return [([group], config_file)]
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py
index b7e6c5eabce8..24648e75c9f6 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py
@@ -237,7 +237,7 @@ def test_config_content_renders_before_manual(tmp_path: Path) -> None:
     assert html.index("Config intro body.") < html.index("Manual body.")
 
 
-def test_config_grouping_node_is_sidebar_only(tmp_path: Path) -> None:
+def test_config_group_without_index_prints_label_heading(tmp_path: Path) -> None:
     html = _render_with_config(
         tmp_path,
         {
@@ -251,15 +251,39 @@ def test_config_grouping_node_is_sidebar_only(tmp_path: Path) -> None:
         },
         {"install.md": "# Install {#install}\n\nInstall body.\n"},
     )
-    # the group adds no heading and no anchor to the body.
-    assert "Guides</h2>" not in html
+    # the group prints its label as a heading without an anchor.
+    assert '<h2 class="title">Guides</h2>' in html
     assert 'id="guides"' not in html
-    # the child renders as a page.
+    # the child renders as a page after the group heading.
     assert '<h2 id="install" class="title" >Install' in html
-    assert "Install body." in html
-    # the sidebar nests the child under the group.
+    assert html.index('Guides</h2>') < html.index('Install body.')
+    # the sidebar nests the child under the group and has no entry for the heading.
     assert '<details><summary><a href="#install">Guides</a></summary>' in html
     assert '<a href="#install">Install</a>' in html
+    assert html.count('>Guides</a>') == 1
+
+
+def test_config_group_with_index_prints_no_label_heading(tmp_path: Path) -> None:
+    html = _render_with_config(
+        tmp_path,
+        {
+            "items": [
+                {
+                    "id": "guides", "label": "Guides", "children": [
+                        {"id": "index", "file": "guides.md"},
+                        {"id": "install", "file": "install.md"},
+                    ]
+                }
+            ]
+        },
+        {
+            "guides.md": "# Guides {#ch-guides}\n",
+            "install.md": "# Install {#install}\n\nInstall body.\n",
+        },
+    )
+    # the index page is the group heading, so the label prints only once.
+    assert len(re.findall(r'>Guides\s*</h2>', html)) == 1
+    assert '<h2 id="ch-guides" class="title" >Guides' in html
 
 
 def test_config_leaf_derives_id_and_label_from_file(tmp_path: Path) -> None:
