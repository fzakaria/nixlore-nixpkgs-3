From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luarocks-packages-updater: format output with the checkout's treefmt
Date: Sun, 13 Dec 2026 15:55:44 +0000
Message-ID: <601907.patch.031e5b8dbfdd@nixpkgs.nixlore.dev>
In-Reply-To: <601907@nixpkgs.nixlore.dev>
References: <601907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601907/commits/031e5b8dbfdd2ced9dce933f58e4ca881a9767ac
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated file was formatted with whichever nixfmt the updater was
built with, such as the channel's in `nix-shell -p
luarocks-packages-updater`. CI checks it with the treefmt pinned in ci/,
which can carry a different nixfmt and also runs nixf-diagnose, so a
regenerated file could fail the format check.

Build that treefmt from the checkout being updated and format in-tree
.nix outputs through it, keeping nixfmt for out-of-tree package sets
and non-.nix output paths.

nixf-diagnose rejects problems nixfmt accepts, such as undefined
variables, so render and format each package alone in the generated
file's scope and keep its formatted expression. A bad package then keeps
its previous expression instead of failing the whole file, and
per-package --auto-fix edits are preserved instead of tripping
nixf-diagnose's single-fix-per-file limit during batch runs. Because
--auto-fix also repairs some syntax errors instead of rejecting them,
parse with Nix before formatting.

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: Codex (GPT-6.3 Astra)
---
 .../lu/luarocks-packages-updater/updater.py   | 132 ++++++++++++------
 1 file changed, 87 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index bdb47f15aec6..667ac4af0e3e 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -7,14 +7,13 @@
 # $ nix run nixpkgs#python3Packages.flake8 -- --ignore E501,E265,E402 updater.py
 
 import csv
+import functools
 import inspect
 import logging
 import os
 import re
-import shutil
 import subprocess
 import sys
-import tempfile
 import textwrap
 from dataclasses import dataclass
 from multiprocessing.dummy import Pool
@@ -52,12 +51,22 @@ PKG_LIST = "maintainers/scripts/luarocks-packages.csv"
 TMP_FILE = "$(mktemp)"
 GENERATED_NIXFILE = "pkgs/development/lua-modules/generated-packages.nix"
 
-HEADER = """/*
+HEADER = f"""/*
   {GENERATED_NIXFILE} is an auto-generated file -- DO NOT EDIT!
   Regenerate it with: nix run nixpkgs#luarocks-packages-updater
   You can customize the generated packages in pkgs/development/lua-modules/overrides.nix
 */
-""".format(GENERATED_NIXFILE=GENERATED_NIXFILE)
+
+{{
+  stdenv,
+  lib,
+  fetchurl,
+  fetchgit,
+  callPackage,
+  ...
+}}:
+final: prev: {{
+"""
 
 FOOTER = (
     textwrap.dedent("""
@@ -257,35 +266,20 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
         if failures:
             raise LuaUpdateError(failures)
 
-    def generate_nix(self, results: list[tuple[LuaPlugin, str]], outfilename: str):
-        with tempfile.NamedTemporaryFile("w+", suffix=".nix") as f:
-            f.write(HEADER)
-            header2 = textwrap.dedent(
-                """
-            {
-              stdenv,
-              lib,
-              fetchurl,
-              fetchgit,
-              callPackage,
-              ...
-            }:
-            final: prev: {
-            """
-            )
-            f.write(header2)
-            for plugin, nix_expr in results:
-                # Preserved packages also need canonical license metadata.
-                nix_expr = normalize_license_metadata(nix_expr)
-                f.write(f"  {plugin.normalized_name} = {nix_expr}")
-            f.write(FOOTER)
-            f.flush()
+    def _nix_formatter(self, outfile: str | Path) -> list[str]:
+        root = None
+        if self.nixpkgs_repo is not None and self.nixpkgs_repo.working_tree_dir is not None:
+            root = Path(self.nixpkgs_repo.working_tree_dir)
+        return nix_formatter(root, Path(outfile))
 
-            subprocess.run(["nixfmt", f.name], check=True)
-
-            # if everything went fine, move the generated file to its destination
-            # using copy since move doesn't work across disks
-            shutil.copy(f.name, outfilename)
+    def generate_nix(self, results: list[tuple[LuaPlugin, str]], outfilename: str):
+        formatter = self._nix_formatter(outfilename)
+        try:
+            formatted = format_nix(render_nix(results), formatter)
+        except subprocess.CalledProcessError as e:
+            log.error("Could not format %s: %s", outfilename, e.stderr or e)
+            raise
+        Path(outfilename).write_text(formatted)
 
         print(f"updated {outfilename}")
 
@@ -410,8 +404,11 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
                     r = extract_rev(expr)
                     old_versions[name] = f"{v}-{r}" if r else v
 
+            # Resolve the formatter before the worker threads share it.
+            formatter = self._nix_formatter(output_file)
+
             with Pool(processes=config.proc) as pool:
-                results = pool.map(generate_pkg_nix, specs_to_process)
+                results = pool.map(functools.partial(generate_pkg_nix, formatter=formatter), specs_to_process)
 
             results_map = {}
             for plug, nix_expr, error in results:
@@ -497,7 +494,59 @@ def run_luarocks(cmd: list[str]) -> str:
     return subprocess.check_output(cmd, text=True)
 
 
-def generate_pkg_nix(plug: LuaPlugin):
+@functools.cache
+def nixpkgs_treefmt(root: Path) -> str:
+    """Build the treefmt that Nixpkgs CI checks formatting with."""
+    out = subprocess.check_output(["nix-build", "--no-out-link", str(root / "ci"), "-A", "fmt.pkg"], text=True).strip()
+    return str(Path(out) / "bin" / "treefmt")
+
+
+def nix_formatter(root: Path | None, outfile: Path) -> list[str]:
+    """Return the command that formats outfile from stdin."""
+    if root is not None:
+        root = root.resolve()
+        outfile = outfile.resolve()
+        if (root / "ci" / "treefmt.nix").exists() and outfile.suffix == ".nix" and outfile.is_relative_to(root):
+            return [nixpkgs_treefmt(root), "--tree-root", str(root), "--stdin", str(outfile)]
+    # Out-of-tree, non-repo, or non-.nix targets fall back to nixfmt.
+    return ["nixfmt", "-"]
+
+
+def render_nix(results: list[tuple[LuaPlugin, str]]) -> str:
+    # Preserved packages also need canonical license metadata.
+    entries = (f"  {plugin.normalized_name} = {normalize_license_metadata(nix_expr)}" for plugin, nix_expr in results)
+    return f"{HEADER}{''.join(entries)}{FOOTER}"
+
+
+def extract_formatted_pkg(formatted: str, attr_name: str) -> str:
+    """Extract a package's formatted RHS from a single-package file."""
+    start_marker = "final: prev: {"
+    _, sep, rest = formatted.partition(start_marker)
+    if not sep or not rest.endswith(FOOTER):
+        raise ValueError("Formatted output missing expected wrapper")
+    body = rest.removesuffix(FOOTER).strip()
+    prefix = f"{attr_name} ="
+    if not body.startswith(prefix):
+        raise ValueError(f"Formatted output missing attribute {attr_name}")
+    return body.removeprefix(prefix).strip() + "\n\n"
+
+
+def format_nix(content: str, formatter: list[str]) -> str:
+    # Parse strictly before formatting: `luarocks nix` can exit 0 with malformed
+    # output, and Nixpkgs' treefmt runs `nixf-diagnose --auto-fix` before nixfmt,
+    # which silently repairs parse errors such as a missing `;` and exits 0.
+    subprocess.run(
+        ["nix-instantiate", "--parse", "-"],
+        input=content,
+        text=True,
+        stdout=subprocess.DEVNULL,
+        stderr=subprocess.PIPE,
+        check=True,
+    )
+    return subprocess.run(formatter, input=content, text=True, capture_output=True, check=True).stdout
+
+
+def generate_pkg_nix(plug: LuaPlugin, formatter: list[str]) -> tuple[LuaPlugin, str | None, str | None]:
     """
     Generate nix expression for a luarocks package
     Our cache key associates "p.name-p.version" to its rockspec
@@ -534,18 +583,11 @@ def generate_pkg_nix(plug: LuaPlugin):
                 cmd.append(f"--lua-dir={lua_dir}")
 
         output = run_luarocks(cmd)
-        subprocess.run(
-            ["nixfmt", "-"],
-            input=output,
-            text=True,
-            stdout=subprocess.DEVNULL,
-            stderr=subprocess.PIPE,
-            check=True,
-        )
-        ## FIXME: luarocks nix command output isn't formatted properly
-        output = normalize_license_metadata(output)
         output = "callPackage(\n" + output.strip() + ") {};\n\n"
-        return (plug, output, None)
+        # Format each package alone so one bad expression fails only its own update
+        # and per-package nixf-diagnose auto-fixes are kept for the full file.
+        formatted = format_nix(render_nix([(plug, output)]), formatter)
+        return (plug, extract_formatted_pkg(formatted, plug.normalized_name), None)
     except subprocess.CalledProcessError as e:
         log.error("Failed to generate nix expression for %s: %s", plug.name, e)
         return (plug, None, e.stderr or str(e))
