From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: add basic tests
Date: Thu, 30 Apr 2020 18:19:46 +0000
Message-ID: <85976.c622020545@nixpkgs.nixlore.dev>
In-Reply-To: <85976@nixpkgs.nixlore.dev>
References: <85976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85976#issuecomment-622020545
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that #86416 with the following patch successfully passes `typelib-self-user-has-gi-typelib-path` test.


```patch
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
@@ -13,13 +13,14 @@
 
 makeSetupHook {
   deps = lib.optional (!stdenv.isDarwin) dconf.lib ++ [
-    gtk3
-    librsvg
+    # gtk3
+    # librsvg
     makeWrapper
   ];
   substitutions = {
     passthru.tests = let
       sample-project = ./tests/sample-project;
+      gobject-introspection-setup-hook = makeSetupHook {} gobject-introspection.setupHook;
       skip = cond: lib.optionalString cond ''touch $out; echo "Skipping test $name"; exit'';
     in rec {
       basic = stdenv.mkDerivation {
@@ -58,7 +59,7 @@ makeSetupHook {
         src = sample-project;
 
         nativeBuildInputs = [
-          gobject-introspection
+          gobject-introspection-setup-hook
           wrapGAppsHook
         ];
 
@@ -84,7 +85,7 @@ makeSetupHook {
         src = sample-project;
 
         nativeBuildInputs = [
-          gobject-introspection
+          gobject-introspection-setup-hook
           wrapGAppsHook
         ];
 

```
