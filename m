From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: fix Darwin regression for lmdb
Date: Mon, 17 Feb 2020 02:15:40 +0000
Message-ID: <80191.c586789661@nixpkgs.nixlore.dev>
In-Reply-To: <80191@nixpkgs.nixlore.dev>
References: <80191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80191#issuecomment-586789661
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue might be with this line
https://github.com/NixOS/nixpkgs/blob/8d4509e34d85501dca2eed1a2dfbd5c0611b0f5b/pkgs/development/haskell-modules/generic-builder.nix#L393

It used to add "links" directory and replace other directory or multiple directories. After the 8d4509e34d85501dca2eed1a2dfbd5c0611b0f5b it only replaces all directories in the "dynamic-library-dirs:".

This can be demonstrated using an override:
```diff
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8f127e9490d..21481682143 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -15,6 +15,15 @@ with haskellLib;
 
 self: super: {
 
+lmdb-simple = super.lmdb-simple.overrideAttrs (old: {
+  setupCompilerEnvironmentPhase =
+    builtins.replaceStrings [
+      ''sed -i "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," "$f"''
+    ] [
+      ''sed -i "s,dynamic-library-dirs: ,dynamic-library-dirs: $dynamicLinksDir ," "$f"''
+    ] old.setupCompilerEnvironmentPhase;
+});
+
   # Arion's test suite needs a Nixpkgs, which is cumbersome to do from Nixpkgs
   # itself. For instance, pkgs.path has dirty sources and puts a huge .git in the
   # store. Testing is done upstream.
```
