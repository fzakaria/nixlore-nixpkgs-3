From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document .override (old: ...)
Date: Tue, 13 Aug 2019 17:43:19 +0000
Message-ID: <66546.c520935174@nixpkgs.nixlore.dev>
In-Reply-To: <66546@nixpkgs.nixlore.dev>
References: <66546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66546#issuecomment-520935174
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, we can fix it to do the unsurprising thing. A quick hack that seems to work (a bit ugly, but a noop change that keeps all of nixpkgs evaluating)

```diff
diff --git a/lib/customisation.nix b/lib/customisation.nix
index aaaaaaaaaaa..bbbbbbbbbbb 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -67,7 +67,8 @@ rec {
   makeOverridable = f: origArgs:
     let
       ff = f origArgs;
-      overrideWith = newArgs: origArgs // (if lib.isFunction newArgs then newArgs origArgs else newArgs);
+      # builtins.isFunction is important here, one can't apply lib.functionArgs to things with `__functor`
+      overrideWith = newArgs: origArgs // (if lib.isFunction newArgs then newArgs (if builtins.isFunction f then lib.functionArgs f // origArgs else origArgs) else newArgs);
     in
       if builtins.isAttrs ff then (ff // {
         override = newArgs: makeOverridable f (overrideWith newArgs);
```

with the above the desired

```diff
+      gssSupport = !stdenv.isDarwin && old.gssSupport;
```

from the other PR evaluates as expected.

On to the issue of handling `__functor`s I tried adding

```diff
+  extractFunction = f:
+    if builtins.isFunction f then f
+    else if f ? __functor then extractFunction (f.__functor f)
+    else throw "not a function";
```

near `isFunction` in `lib/trivial.nix` and doing this instead of the above

```diff
-      overrideWith = newArgs: origArgs // (if lib.isFunction newArgs then newArgs (if builtins.isFunction f then lib.functionArgs f // origArgs else origArgs) else newArgs);
+      overrideWith = newArgs: origArgs // (if lib.isFunction newArgs then newArgs (if lib.isFunction f then lib.functionArgs (lib.extractFunction f) // origArgs else origArgs) else newArgs);
```

but then something in the Haskell infra stops evaluating for mysterious reasons...
