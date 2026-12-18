From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: don't install test suite artifacts
Date: Fri, 18 Dec 2026 05:40:41 +0000
Message-ID: <603233.rc4973380889@nixpkgs.nixlore.dev>
In-Reply-To: <603233.patch.c143b9683224@nixpkgs.nixlore.dev>
References: <603233@nixpkgs.nixlore.dev> <603233.patch.c143b9683224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603233#discussion_r4973380889
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -284,6 +284,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    ''
>    + lib.optionalString (!finalAttrs.purgeNixReferences) ''
> +    rm -f src/runtime/embedcore-sbcl src/runtime/wrappedcore.o

Very interesting, but if this is how sbcl build process behaves I'd rather solve it comprehensively than expose ourselves to opt-in test artifact wack-a-mole.

https://github.com/NixOS/nixpkgs/commit/e98d7cbe0c41371cadc532a3112185aa4e6268de

```diff
diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index b38d56a691dd..cbf900b7104c 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -268,11 +268,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  # From the INSTALL docs
+  # SBCL leaves test artifacts in the build directory.  Build in a tempdir to
+  # avoid including in the final closure.
   checkPhase = ''
     runHook preCheck
 
-    (cd tests && sh run-tests.sh)
+    test_dir="$(mktemp -d)"
+    cp -r . "$test_dir/sbcl"
+    (cd "$test_dir/sbcl/tests" && sh run-tests.sh)
 
     runHook postCheck
   '';
```

is how I'd rather solve it.
