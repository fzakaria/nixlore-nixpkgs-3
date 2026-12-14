From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos-render-docs: print identifiers' current locations
Date: Mon, 14 Dec 2026 23:03:25 +0000
Message-ID: <602544.patch.3827e75f7673@nixpkgs.nixlore.dev>
In-Reply-To: <602544@nixpkgs.nixlore.dev>
References: <602544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602544/commits/3827e75f767370f1f5e76f6f5e2a3bd24b622e58
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_render_docs/manual.py           | 67 +++++++++++++------
 .../src/nixos_render_docs/redirects.py        |  5 +-
 .../src/tests/test_manual.py                  | 41 ++++++++++++
 3 files changed, 90 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index ab8f857233dd..cd59313bf768 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -23,7 +23,7 @@ from .manual_structure import (
     make_xml_id,
 )
 from .md import Converter, Renderer
-from .redirects import Redirects
+from .redirects import IGNORED_IDENTIFIER_PATTERNS, Redirects
 from .src_error import SrcError
 
 
@@ -39,17 +39,13 @@ class BaseConverter(Converter[md.TR], Generic[md.TR]):
     _base_paths: list[Path]
     _current_type: list[TocEntryType]
 
-    def convert(self, infile: Path, outfile: Path) -> None:
+    def _read(self, infile: Path, outfile: Path) -> list[Token]:
         self._base_paths = [ infile ]
         self._current_type = ['book']
-        try:
-            tokens = self._parse(infile.read_text())
-            self._prepend_config(infile, tokens)
-            self._postprocess(infile, outfile, tokens)
-            converted = self._renderer.render(tokens)
-            outfile.write_text(converted)
-        except Exception as e:
-            raise RuntimeError(f"failed to render manual {infile}") from e
+        tokens = self._parse(infile.read_text())
+        self._prepend_config(infile, tokens)
+        self._postprocess(infile, outfile, tokens)
+        return tokens
 
     def _postprocess(self, infile: Path, outfile: Path, tokens: Sequence[Token]) -> None:
         pass
@@ -690,7 +686,7 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
         self._redirection_targets = set()
         # renderer not set on purpose since it has a dependency on the output path!
 
-    def convert(self, infile: Path, outfile: Path) -> None:
+    def _setup(self, infile: Path, outfile: Path) -> None:
         try:
             self._config = self._load_config()
         except Exception as e:
@@ -699,7 +695,37 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
         self._renderer = ManualHTMLRenderer(
             'book', self._revision, self._html_params, self._manpage_urls, self._xref_targets,
             self._redirects, infile.parent, outfile.parent, sidebar_open)
-        super().convert(infile, outfile)
+
+    def convert(self, infile: Path, outfile: Path) -> None:
+        self._setup(infile, outfile)
+        try:
+            tokens = self._read(infile, outfile)
+            if self._redirects:
+                self._redirects.validate(self._xref_targets)
+                server_redirects = self._redirects.get_server_redirects()
+                with open(outfile.parent / '_redirects', 'w') as server_redirects_file:
+                    formatted_server_redirects = []
+                    for from_path, to_path in server_redirects.items():
+                        formatted_server_redirects.append(f"{from_path} {to_path} 301")
+                    server_redirects_file.write("\n".join(formatted_server_redirects))
+            outfile.write_text(self._renderer.render(tokens))
+        except Exception as e:
+            raise RuntimeError(f"failed to render manual {infile}") from e
+
+    def collect(self, infile: Path, outfile: Path) -> None:
+        self._setup(infile, outfile)
+        try:
+            self._read(infile, outfile)
+        except Exception as e:
+            raise RuntimeError(f"failed to collect identifier locations from manual {infile}") from e
+
+    @property
+    def locations(self) -> dict[str, str]:
+        return {
+            id: f"{t.path}#{id}"
+            for id, t in self._xref_targets.items()
+            if not id.startswith(IGNORED_IDENTIFIER_PATTERNS)
+        }
 
     def _load_config(self) -> ConfigManifest | None:
         if self._config_path is None:
@@ -1014,14 +1040,6 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
                 )
 
         TocEntry.collect_and_link(self._xref_targets, tokens)
-        if self._redirects:
-            self._redirects.validate(self._xref_targets)
-            server_redirects = self._redirects.get_server_redirects()
-            with open(outfile.parent / '_redirects', 'w') as server_redirects_file:
-                formatted_server_redirects = []
-                for from_path, to_path in server_redirects.items():
-                    formatted_server_redirects.append(f"{from_path} {to_path} 301")
-                server_redirects_file.write("\n".join(formatted_server_redirects))
 
 
 class _DeprecatedDepthFlag(argparse.Action):
@@ -1058,6 +1076,9 @@ This flag will replace --infile and `{=include=}` directives in the future
     p.add_argument('--no-navheader', default=False, action='store_true')
     p.add_argument('--header', type=Path,
                    help='Inject any html fragment into the <body> as first child')
+    p.add_argument('--dump-locations', default=False, action='store_true',
+                   help='Print a mapping of identifiers to their location '
+                        'without writing any output files.')
     p.add_argument('infile', type=Path)
     p.add_argument('outfile', type=Path)
 
@@ -1073,7 +1094,11 @@ def _run_cli_html(args: argparse.Namespace) -> None:
             HTMLParameters(args.generator, args.stylesheet, args.script,
                            args.sidebar_depth, args.media_dir, args.header, args.no_navheader),
             json.load(manpage_urls), redirects, args.experimental_config)
-        md.convert(args.infile, args.outfile)
+        if args.dump_locations:
+            md.collect(args.infile, args.outfile)
+            print(json.dumps(md.locations, indent=2))
+        else:
+            md.convert(args.infile, args.outfile)
 
 def build_cli(p: argparse.ArgumentParser) -> None:
     formats = p.add_subparsers(dest='format', required=True)
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
index e8ddfee895ef..9df7d7923ed7 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
@@ -4,6 +4,8 @@ from pathlib import Path
 
 from .manual_structure import XrefTarget
 
+IGNORED_IDENTIFIER_PATTERNS = ("opt-", "auto-generated-", "function-library-", "service-opt-", "systemd-service-opt")
+
 
 class RedirectsError(Exception):
     def __init__(
@@ -100,10 +102,9 @@ class Redirects:
           - The first element of an identifier's redirects list must denote its current location.
         """
         xref_targets = {}
-        ignored_identifier_patterns = ("opt-", "auto-generated-", "function-library-", "service-opt-", "systemd-service-opt")
         for id, target in initial_xref_targets.items():
             # filter out automatically generated identifiers from module options and library documentation
-            if id.startswith(ignored_identifier_patterns):
+            if id.startswith(IGNORED_IDENTIFIER_PATTERNS):
                 continue
             xref_targets[id] = target
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py
index 0e150eac5660..b7e6c5eabce8 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py
@@ -6,6 +6,7 @@ from pathlib import Path
 
 import pytest
 from nixos_render_docs.manual import HTMLConverter, HTMLParameters
+from nixos_render_docs.redirects import Redirects
 
 
 def _parse_xhtml(text: str) -> None:
@@ -337,6 +338,46 @@ def test_duplicate_heading_id_fails(tmp_path: Path) -> None:
     assert "duplicate id" in str(excinfo.value.__cause__)
 
 
+def test_collected_locations(tmp_path: Path) -> None:
+    (tmp_path / "index.md").write_text("\n".join([
+        "# Manual {#manual}",
+        "## Subtitle",
+        "",
+        "```{=include=} chapters html:into-file=//foo.html",
+        "foo.md",
+        "```",
+    ]))
+
+    (tmp_path / "foo.md").write_text("\n".join([
+        "# Foo {#foo}",
+        "## Bar {#bar}",
+        # Identifiers the redirects check ignores, such as options, are left out
+        "## Option {#opt-baz}",
+    ]))
+
+    redirects = Redirects(
+        {
+            "manual": ["index.html#manual"],
+            "foo": ["foo.html#foo"],
+            # A stale entry, as right after moving a section to another page, must not stop the output
+            "bar": ["index.html#bar"],
+        },
+        "",
+    )
+
+    md = HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, Path("")), {}, redirects)
+    out = tmp_path / "out"
+    out.mkdir()
+    md.collect(tmp_path / "index.md", out / "index.html")
+
+    assert list(out.iterdir()) == []
+    assert md.locations == {
+        "manual": "index.html#manual",
+        "foo": "foo.html#foo",
+        "bar": "foo.html#bar",
+    }
+
+
 def test_config_malformed_node_fails(tmp_path: Path) -> None:
     with pytest.raises(RuntimeError) as excinfo:
         _render_with_config(
