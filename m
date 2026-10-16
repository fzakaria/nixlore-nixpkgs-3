From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc/writers: clarify Lua 5.5 migration limits
Date: Fri, 16 Oct 2026 00:25:18 +0000
Message-ID: <574653.patch.a4e2af7f1e36@nixpkgs.nixlore.dev>
In-Reply-To: <574653@nixpkgs.nixlore.dev>
References: <574653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574653/commits/a4e2af7f1e365c4d61eca46e86bd9a02eba8a1c7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Name the removed compatibility globals and current luacheck limits so
runtime support is not confused with build-time validation. Explain
how to retain the legacy binary output layout.

Assisted-by: Codex (GPT-6.1-Sol)
Assisted-by: Claude (Opus 5.5)
---
 doc/release-notes/rl-2705.section.md | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index be6b925c77c3..9a32d77441f0 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -54,7 +54,21 @@
 - `vimPlugins.nvim-treesitter-legacy` has been dropped, as the rewrite (`vimPlugins.nvim-treesitter`) has replaced it.
 
 - `writers.writeLua` and `writers.writeLuaBin` now use Lua 5.5 (`lua5_5`) instead of `lua5_2_compat`.
-  To retain the previous interpreter, use `pkgs.writers.makeLuaWriter pkgs.lua5_2_compat pkgs.lua5_2_compat.pkgs pkgs.buildPackages.lua5_2_compat.pkgs`.
+  Replace compatibility globals such as `loadstring` and `unpack` with `load` and `table.unpack`.
+  The build-time check, Luacheck 1.2.0, does not report these globals, but rejects valid Lua 5.5 `global` declarations and `table.create` calls.
+  To keep the previous interpreter, define a writer with `lua5_2_compat`.
+  Replace `writeLuaBin "<name>"` with `writeLua52 "/bin/<name>"`:
+
+  ```nix
+  let
+    writeLua52 =
+      pkgs.writers.makeLuaWriter pkgs.lua5_2_compat pkgs.lua5_2_compat.pkgs
+        pkgs.buildPackages.lua5_2_compat.pkgs;
+  in
+  writeLua52 "/bin/hello" { } ''
+    print(unpack({ "hello" }))
+  ''
+  ```
 
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
