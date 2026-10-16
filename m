From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] writers.writeLua: use Lua 5.5
Date: Fri, 16 Oct 2026 00:25:17 +0000
Message-ID: <574653.patch.4ea85c4f67da@nixpkgs.nixlore.dev>
In-Reply-To: <574653@nixpkgs.nixlore.dev>
References: <574653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574653/commits/4ea85c4f67dadc8d9120cab6aa2d384a665854da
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
index 61a739ef5236..bef2468cfe44 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -105,6 +105,9 @@
 
 - `sherpa-onnx` has been updated to 2.0, which no longer embeds espeak-ng and piper-phonemize. Text-to-speech callers that relied on piper models have to phonemize outside the library and pass `phoneme_codepoints` or `tokens` instead of `text`.
 
+- `writers.writeLua` and `writers.writeLuaBin` now use Lua 5.5 (`lua5_5`) instead of `lua5_2_compat`.
+  To retain the previous interpreter, use `pkgs.writers.makeLuaWriter pkgs.lua5_2_compat pkgs.lua5_2_compat.pkgs pkgs.buildPackages.lua5_2_compat.pkgs`.
+
 - The default Android NDK version has been raised to 30, and the default SDK version to 37.
   NDK 27 has been removed, as it is end‐of‐life.
 
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 441f47120d7f..7145583c82e3 100644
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
