From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Mon, 02 May 2016 03:43:12 +0000
Message-ID: <15095.c216100247@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216100247
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see a potential problem regarding the above definitions of `makeObject`: its idea of `override` is different than `callPackage`'s.

`callPackage` provides an `override` attribute with allows you to change the _inputs_ to a function, while `makeObject` provides an `override` attribute that allows you to modify and/or extend the _outputs_. If you compose `callPackage` over `makeObject`, the `override` function from `callPackage` clobbers the one from `makeObject`. Even with that problem aside, the conflation of the word `override` is potentially confusing.

To address that last point, I'm thinking that `makeObject` should instead provide an `extend` attribute, that way the word `override` isn't overloaded.

That also happens to resolve the first point, but that does make me wonder about how combinations of `override` and `extend` should behave. With that change alone, doing `(somePkgSet.extend (self: super: { /* ... */ }).override { /* ... args ... */ }` will result in the extensions from `extFn` being ignored, as `override` will result in the package function being re-evaluated. In a similar vein, the result of `extend` will lose the `override` attribute. Adding a new function analogous to `callPackage` but for recursive, extensible package sets would fix that. I see two alternative implementations:

---

**Option 1 - don't preserve extensions when overriding**

```
callRecPackagesWith = autoArgs: fn: args:
  let
    f = if builtins.isFunction fn then fn else import fn;
    auto = builtins.intersectAttrs (builtins.functionArgs f) autoArgs;
    go = args: lib.makeObject (self:
      f args self // { override = newArgs: go (args // newArgs); }
    );
  in go (auto // args);

# Examples (common between both implementations):
fn = { foo, bar, baz, quux }: self: { inherit foo bar baz quux; };
crp = callRecPackagesWith { foo = "foo"; bar = "bar"; baz = "baz"; quux = "quux"; };
a = crp fn { foo = "AAA"; };
b = a.override { bar = "BBB"; };
c = b.extend (self: super: { baz = super.baz + " CCC"; });
d = c.override { baz = "DDD"; };
```

```
nix-repl> :l ./lib
Added 321 variables.

nix-repl> a
{ bar = "bar"; baz = "baz"; extend = «lambda»; foo = "AAA"; override = «lambda»; quux = "quux"; }

nix-repl> b
{ bar = "BBB"; baz = "baz"; extend = «lambda»; foo = "AAA"; override = «lambda»; quux = "quux"; }

nix-repl> c
{ bar = "BBB"; baz = "baz CCC"; extend = «lambda»; foo = "AAA"; override = «lambda»; quux = "quux"; }

nix-repl> d
{ bar = "BBB"; baz = "DDD"; extend = «lambda»; foo = "AAA"; override = «lambda»; quux = "quux"; }
```

Note how in `d` we lose the extension on `baz`.

---

**Option 2 - do preserve extensions when overriding**

```
callRecPackagesWith = autoArgs: fn: args:
  let
    f = if builtins.isFunction fn then fn else import fn;
    auto = builtins.intersectAttrs (builtins.functionArgs f) autoArgs;
    go = extensions: args:
      lib.fix (self:
        lib.extends extensions (f args) self
          // { override = newArgs: go extensions (args // newArgs); }
          // { extend = extFn: go (lib.composeExtensions extFn extensions) args; }
      );
  in go (self: super: {}) (auto // args);

# Examples (common between both implementations):
fn = { foo, bar, baz, quux }: self: { inherit foo bar baz quux; };
crp = callRecPackagesWith { foo = "foo"; bar = "bar"; baz = "baz"; quux = "quux"; };
a = crp fn { foo = "AAA"; };
b = a.override { bar = "BBB"; };
c = b.extend (self: super: { baz = super.baz + " CCC"; });
d = c.override { baz = "DDD"; };
```

```
nix-repl> :l ./lib
Added 321 variables.

nix-repl> a
{ bar = "bar"; baz = "baz"; extend = «lambda»; foo = "AAA"; override = «lambda»; quux = "quux"; }

nix-repl> b
{ bar = "BBB"; baz = "baz"; extend = «lambda»; foo = "AAA"; override = «lambda»; quux = "quux"; }

nix-repl> c
{ bar = "BBB"; baz = "baz CCC"; extend = «lambda»; foo = "AAA"; override = «lambda»; quux = "quux"; }

nix-repl> d
{ bar = "BBB"; baz = "DDD CCC"; extend = «lambda»; foo = "AAA"; override = «lambda»; quux = "quux"; }1
```

Note how in `d` we _keep_ the extension on `baz`, and we see that `d.baz == "DDD CCC"`.

---

**TL;DR**

I think I'd like to have the second `callRecPackagesWith` (though I'd like a less atrocious name for it), and I'd like to rename `makeObject`'s `override` to `extend`.

@Ericson2314 How does that sound?
