From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc/writers: clarify Lua 5.5 migration limits
Date: Fri, 16 Oct 2026 00:25:18 +0000
Message-ID: <574653.patch.8b3112058b7a@nixpkgs.nixlore.dev>
In-Reply-To: <574653@nixpkgs.nixlore.dev>
References: <574653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574653/commits/8b3112058b7a81ba129dd767b582d7d63d221330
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
index bef2468cfe44..2bd55e9f7c02 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -106,7 +106,21 @@
 - `sherpa-onnx` has been updated to 2.0, which no longer embeds espeak-ng and piper-phonemize. Text-to-speech callers that relied on piper models have to phonemize outside the library and pass `phoneme_codepoints` or `tokens` instead of `text`.
 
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
 
 - The default Android NDK version has been raised to 30, and the default SDK version to 37.
   NDK 27 has been removed, as it is end‐of‐life.
