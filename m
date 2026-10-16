From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] writers.writeLua: use Lua 5.5
Date: Fri, 16 Oct 2026 00:25:09 +0000
Message-ID: <574652.patch.2b0478af75f4@nixpkgs.nixlore.dev>
In-Reply-To: <574652@nixpkgs.nixlore.dev>
References: <574652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574652/commits/2b0478af75f45fd7e9933da0ffdb49ed8294ee60
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select matching Lua 5.5 runtime and build-platform package sets now
that luacheck starts correctly on 5.5. Keep the custom-interpreter
factory available for scripts that need Lua 5.2 compatibility.

Assisted-by: Codex (GPT-6.1-Sol)
---
 doc/release-notes/rl-2705.section.md   | 3 +++
 pkgs/build-support/writers/scripts.nix | 2 +-
 pkgs/build-support/writers/test.nix    | 8 ++++++++
 3 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b4631cf489dc..be6b925c77c3 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -53,6 +53,9 @@
 
 - `vimPlugins.nvim-treesitter-legacy` has been dropped, as the rewrite (`vimPlugins.nvim-treesitter`) has replaced it.
 
+- `writers.writeLua` and `writers.writeLuaBin` now use Lua 5.5 (`lua5_5`) instead of `lua5_2_compat`.
+  To retain the previous interpreter, use `pkgs.writers.makeLuaWriter pkgs.lua5_2_compat pkgs.lua5_2_compat.pkgs pkgs.buildPackages.lua5_2_compat.pkgs`.
+
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
 
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 24673d2bd6ce..134652e347ee 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1045,7 +1045,7 @@ rec {
 
     :::
   */
-  writeLua = makeLuaWriter pkgs.lua5_2_compat pkgs.lua52Packages buildPackages.lua52Packages;
+  writeLua = makeLuaWriter pkgs.lua5_5 pkgs.lua55Packages buildPackages.lua55Packages;
 
   writeLuaBin = name: writeLua "/bin/${name}";
 
diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index 894be508c660..4995e3572e80 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -39,6 +39,7 @@ let
     writeJSBin
     writeJSON
     writeLua
+    writeLuaBin
     writeNim
     writeNimBin
     writeNu
@@ -472,10 +473,17 @@ recurseIntoAttrs {
 
     luaNoLibs = expectSuccess (
       writeLua "test-writers-lua-no-libs" { } ''
+        assert(_VERSION == "Lua 5.5")
         print("success")
       ''
     );
 
+    luaInvalidSyntax = testers.testBuildFailure (
+      writeLuaBin "test-writers-lua-invalid-syntax" { } ''
+        local =
+      ''
+    );
+
     rubyNoLibs = expectSuccess (
       writeRuby "test-writers-ruby-no-libs" { } ''
         puts "success"
