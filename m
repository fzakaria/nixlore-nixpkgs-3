From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why don't apple_sdk frameworks use __propagatedImpureHostDeps?
Date: Sat, 12 Oct 2019 03:04:32 +0000
Message-ID: <67166.c541277824@nixpkgs.nixlore.dev>
In-Reply-To: <67166@nixpkgs.nixlore.dev>
References: <67166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67166#issuecomment-541277824
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only do we need to change how `__propagatedImpureHostDeps` works for libraries to propagate more than one level up, it also turns out that our propagation of impure host deps and sandbox profile was also just completely broken since it used `lib.concatLists` instead of `lib.flatten`.

Fixing the `concatLists` vs `flatten` causes e.g. `cargo` to sprout reasonable `__impureHostDeps`, but it won't fix nested cases (e.g. binary A requires library B which requires Security.framework). Changing propagation should fix it, but either way we can end up with some pretty large `__impureHostDeps` lists, and this will cause pretty much the entire world to be rebuilt on darwin.

Given all that, my proposed patch looks like

```diff
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index a11b280b047..f392f9dffa1 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -164,21 +164,25 @@ in rec {
         lib.concatMap (input: input.__propagatedSandboxProfile or [])
           (stdenv.extraNativeBuildInputs
            ++ stdenv.extraBuildInputs
-           ++ lib.concatLists dependencies);
+           ++ lib.flatten dependencies);
 
       computedPropagatedSandboxProfile =
         lib.concatMap (input: input.__propagatedSandboxProfile or [])
-          (lib.concatLists propagatedDependencies);
+          (lib.flatten propagatedDependencies);
 
       computedImpureHostDeps =
         lib.unique (lib.concatMap (input: input.__propagatedImpureHostDeps or [])
           (stdenv.extraNativeBuildInputs
            ++ stdenv.extraBuildInputs
-           ++ lib.concatLists dependencies));
+           ++ lib.flatten dependencies));
 
+      # Unlike other propagations, we may need impureHostDeps to be made available on all indirect
+      # dependents. In particular, if the current derivation is a library, anything that indirectly
+      # links to it will need these.
       computedPropagatedImpureHostDeps =
         lib.unique (lib.concatMap (input: input.__propagatedImpureHostDeps or [])
-          (lib.concatLists propagatedDependencies));
+          (lib.flatten propagatedDependencies
+          ++ lib.flatten dependencies));
 
       derivationArg =
         (removeAttrs attrs
```

This does unfortunately mean that e.g. any frameworks used by `cargo` will end up propagating into the impure host deps of every single rust package, but AFAICT the only way to fix that is to explicitly denote which derivations are libraries and which are build tools.
