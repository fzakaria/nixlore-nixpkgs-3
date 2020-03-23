From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Revert "nixos-options: findAlongAttrPath() now returns position"
Date: Mon, 23 Mar 2020 17:13:21 +0000
Message-ID: <83229.patch.e49e0bb6ce56@nixpkgs.nixlore.dev>
In-Reply-To: <83229@nixpkgs.nixlore.dev>
References: <83229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83229/commits/e49e0bb6ce561c92ee42870165a291bb43e467f7
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 13f2f9053c0773fb695bd08377dad0651827ddaf.
---
 .../modules/installer/tools/nixos-option/nixos-option.cc  | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
index 04beac539ea9..25e8267172f1 100644
--- a/nixos/modules/installer/tools/nixos-option/nixos-option.cc
+++ b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
@@ -231,7 +231,7 @@ MakeError(OptionPathError, EvalError);
 
 Value getSubOptions(Context & ctx, Value & option)
 {
-    Value getSubOptions = evaluateValue(ctx, *findAlongAttrPath(ctx.state, "type.getSubOptions", ctx.autoArgs, option).first);
+    Value getSubOptions = evaluateValue(ctx, *findAlongAttrPath(ctx.state, "type.getSubOptions", ctx.autoArgs, option));
     if (getSubOptions.type != tLambda) {
         throw OptionPathError("Option's type.getSubOptions isn't a function");
     }
@@ -336,7 +336,7 @@ void mapConfigValuesInOption(
 {
     Value * option;
     try {
-        option = findAlongAttrPath(ctx.state, path, ctx.autoArgs, ctx.configRoot).first;
+        option = findAlongAttrPath(ctx.state, path, ctx.autoArgs, ctx.configRoot);
     } catch (Error &) {
         f(path, std::current_exception());
         return;
@@ -505,7 +505,7 @@ void printRecursive(Context & ctx, Out & out, const std::string & path)
 void printAttr(Context & ctx, Out & out, const std::string & path, Value & root)
 {
     try {
-        printValue(ctx, out, *findAlongAttrPath(ctx.state, path, ctx.autoArgs, root).first, path);
+        printValue(ctx, out, *findAlongAttrPath(ctx.state, path, ctx.autoArgs, root), path);
     } catch (Error & e) {
         out << describeError(e);
     }
@@ -514,7 +514,7 @@ void printAttr(Context & ctx, Out & out, const std::string & path, Value & root)
 bool hasExample(Context & ctx, Value & option)
 {
     try {
-        findAlongAttrPath(ctx.state, "example", ctx.autoArgs, option).first;
+        findAlongAttrPath(ctx.state, "example", ctx.autoArgs, option);
         return true;
     } catch (Error &) {
         return false;
