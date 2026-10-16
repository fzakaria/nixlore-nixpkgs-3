From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] writers.makeLuaWriter: honor libraries
Date: Fri, 16 Oct 2026 00:25:19 +0000
Message-ID: <574653.patch.843b5a457276@nixpkgs.nixlore.dev>
In-Reply-To: <574653@nixpkgs.nixlore.dev>
References: <574653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574653/commits/843b5a4572768bd88b5d3bfba6379799d4c681a1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the runtime interpreter with the requested modules instead of
silently ignoring them. Reuse Lua package environments so native and
propagated modules load without duplicating search-path handling.

Assisted-by: Codex (GPT-6.1-Sol)
Assisted-by: Claude (Opus 5.5)
---
 doc/release-notes/rl-2705.section.md   |  3 ++
 pkgs/build-support/writers/scripts.nix | 11 ++---
 pkgs/build-support/writers/test.nix    | 57 ++++++++++++++++++--------
 3 files changed, 47 insertions(+), 24 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 2bd55e9f7c02..994b2fe1b8c0 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -106,6 +106,7 @@
 - `sherpa-onnx` has been updated to 2.0, which no longer embeds espeak-ng and piper-phonemize. Text-to-speech callers that relied on piper models have to phonemize outside the library and pass `phoneme_codepoints` or `tokens` instead of `text`.
 
 - `writers.writeLua` and `writers.writeLuaBin` now use Lua 5.5 (`lua5_5`) instead of `lua5_2_compat`.
+  They now load the modules listed in `libraries`, so take these modules from `lua55Packages`.
   Replace compatibility globals such as `loadstring` and `unpack` with `load` and `table.unpack`.
   The build-time check, Luacheck 1.2.0, does not report these globals, but rejects valid Lua 5.5 `global` declarations and `table.create` calls.
   To keep the previous interpreter, define a writer with `lua5_2_compat`.
@@ -122,6 +123,8 @@
   ''
   ```
 
+  Take that writer's `libraries` from `pkgs.lua5_2_compat.pkgs`.
+
 - The default Android NDK version has been raised to 30, and the default SDK version to 37.
   NDK 27 has been removed, as it is end‐of‐life.
 
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 7145583c82e3..512bd42b7fc8 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1003,11 +1003,8 @@ rec {
     makeScriptWriter (
       (removeAttrs args [ "libraries" ])
       // {
-        interpreter = lua.interpreter;
-        # if libraries == []
-        # then lua.interpreter
-        # else (lua.withPackages (ps: libraries)).interpreter
-        # This should support packages! I just cant figure out why some dependency collision happens whenever I try to run this.
+        interpreter =
+          if libraries == [ ] then lua.interpreter else (lua.withPackages (_: libraries)).interpreter;
         check = (
           buildPackages.writers.writeDash "luacheck.sh" ''
             exec ${buildLuaPackages.luacheck}/bin/luacheck "$1"
@@ -1025,8 +1022,8 @@ rec {
     ## `pkgs.writers.writeLua` usage example
 
     ```nix
-    writeLua "test_lua" { libraries = [ pkgs.luaPackages.say ]; } ''
-      s = require("say")
+    writeLua "test_lua" { libraries = [ pkgs.lua55Packages.say ]; } ''
+      local s = require("say")
       s:set_namespace("en")
 
       s:set('money', 'I have %s dollars')
diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index 4995e3572e80..83a9c69ab799 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -1,6 +1,7 @@
 {
   haskellPackages,
   lib,
+  lua55Packages,
   guile-lib,
   akkuPackages,
   katex,
@@ -216,23 +217,13 @@ recurseIntoAttrs {
     #  print(y[0]['test'])
     #'');
 
-    # Could not test this because of external package issues :(
-    #lua = writeLuaBin "test-writers-lua-bin" { libraries = [ pkgs.luaPackages.say ]; } ''
-    #  s = require("say")
-    #  s:set_namespace("en")
-
-    #  s:set('money', 'I have %s dollars')
-    #  s:set('wow', 'So much money!')
-
-    #  print(s('money', {1000})) -- I have 1000 dollars
-
-    #  s:set_namespace("fr") -- switch to french!
-    #  s:set('wow', "Tant d'argent!")
-
-    #  print(s('wow')) -- Tant d'argent!
-    #  s:set_namespace("en")  -- switch back to english!
-    #  print(s('wow')) -- So much money!
-    #'';
+    lua = expectSuccessBin (
+      writeLuaBin "test-writers-lua-bin" { libraries = [ lua55Packages.say ]; } ''
+        local s = require("say")
+        s:set("result", "success")
+        print(s("result"))
+      ''
+    );
 
     #ruby = expectSuccessBin (writeRubyBin "test-writers-ruby-bin" { libraries = [ rubyPackages.rubocop ]; } ''
     #puts "This should work!"
@@ -478,6 +469,21 @@ recurseIntoAttrs {
       ''
     );
 
+    luaCModule = expectSuccess (
+      writeLua "test-writers-lua-c-module" { libraries = [ lua55Packages.luafilesystem ]; } ''
+        local lfs = require("lfs")
+        assert(lfs.attributes(".", "mode") == "directory")
+        print("success")
+      ''
+    );
+
+    luaTransitive = expectSuccess (
+      writeLua "test-writers-lua-transitive" { libraries = [ lua55Packages.luacov ]; } ''
+        assert(type(require("datafile")) == "table")
+        print("success")
+      ''
+    );
+
     luaInvalidSyntax = testers.testBuildFailure (
       writeLuaBin "test-writers-lua-invalid-syntax" { } ''
         local =
@@ -660,6 +666,23 @@ recurseIntoAttrs {
         ''
     );
 
+    lua = expectSuccess (
+      writeLua "test-writers-wrapping-lua"
+        {
+          libraries = [ lua55Packages.say ];
+          makeWrapperArgs = [
+            "--set"
+            "WRITER_RESULT"
+            "success"
+          ];
+        }
+        ''
+          local s = require("say")
+          s:set("result", os.getenv("WRITER_RESULT"))
+          print(s("result"))
+        ''
+    );
+
     rust = expectSuccess (
       writeRust "test-writers-wrapping-rust"
         {
