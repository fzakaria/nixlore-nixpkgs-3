From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: allow static build
Date: Fri, 20 Dec 2019 15:10:51 +0000
Message-ID: <75901.c567957574@nixpkgs.nixlore.dev>
In-Reply-To: <75901@nixpkgs.nixlore.dev>
References: <75901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75901#issuecomment-567957574
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Thank you for your help.

> The problem is that with inherit enableShared; in the derivation you add it to the environment variables. nix-diff can show it (called on the .drv files between your commits and the previous):

I'm starting with nix and didn't know about `nix-diff`, it's a great tool!

> If your plan is to build Haskell executables statically using nixpkgs only, then the most efficient path to that might be to help me with merging static-haskell-nix into nixpkgs, or more concretely, to remove open blockers that prevent it (in particular #61575, because for TemplateHaskell we need both .sos and .as and pkgsStatic only does .as).

I'm interested in some static executables, but I think the only one write is haskell is pandoc. Anyway, I was able to get a static pandoc executable from `static-haskell-nix`, thanks. I can help making other (non haskell) static packages.

> The difference is the absence of lua-arch.patch, but I don't see how this could be unless in some place enableShared = false was set for the normal lua52Packages.luaossl, which doesn't seem to be the case.

It seems that `overrideAttrs` is not being evaluated.  I tried to build the `lua52Packages.luaossl` with this patch

```diff
diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 60742e45a9f..10b82988797 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -42,12 +42,7 @@ in rec {
     sourceVersion = { major = "5"; minor = "2"; patch = "4"; };
     hash = "0jwznq0l8qg9wh5grwg07b5cy3lzngvl5m2nl1ikp6vqssmf9qmr";
   }).overrideAttrs (oldAttrs: rec {
-    patches =
-      if stdenv.isDarwin then
-        [ ./5.2.darwin.patch ]
-      else if oldAttrs.passthru.sharedEnabled then
-        [ dsoPatch52 ]
-      else [ ];
+    patches = [ dsoPatch52 ];
   });
 
   lua5_2_compat = lua5_2.override({
```

but it fails to build with

```
cp: cannot stat 'liblua.so': No such file or directory
cp: cannot stat 'liblua.so.5.2': No such file or directory
cp: cannot stat 'liblua.so.5.2.4': No such file or directory
```

On the other hand, the package build fine (it is downloaded from the cache, so no hash changes) with 

```diff
diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 60742e45a9f..837bc08292c 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -41,6 +41,7 @@ in rec {
   lua5_2 = (callPackage ./interpreter.nix {
     sourceVersion = { major = "5"; minor = "2"; patch = "4"; };
     hash = "0jwznq0l8qg9wh5grwg07b5cy3lzngvl5m2nl1ikp6vqssmf9qmr";
+    patches = [ dsoPatch52 ];
   }).overrideAttrs (oldAttrs: rec {
     patches =
       if stdenv.isDarwin then
```

In `pkgs/top-level/all-packages.nix` we have `lua52Packages = recurseIntoAttrs lua5_2.pkgs;`. Maybe it is a problem in the function `recurseIntoAttrs`?
