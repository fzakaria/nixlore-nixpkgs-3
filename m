From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sun, 16 Jul 2017 17:55:29 +0000
Message-ID: <27319.c315625487@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-315625487
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp

> Still, I fail to understand the need for output, and why it would be different than self, can you clarify a bit more? self is supposed to be the latest state, so output sounds redundant, or this is a bug in the implementation of self.

As I understand it (and perhaps @ElvishJerricco can correct me if I've got any of this wrong), the idea is that the `output` is a projection of the usual fixpoint. Now, when you `override`/`extend`/`overridePackage` the set, you're tweaking the underlying fixpoint, and you get a new resulting projection. This allows for a different interface to be exposed to the end user rather than the inner fixpoint.

One real-world-ish example where this could be useful is when your package set includes a package with a name that conflicts with the typically added `override`/`extend` attributes, so you might want to expose those functions under different names.

More importantly, this separation is leveraged in the implementation: `makeOverridable` now has as its inner fixpoint `{ args = <...>; val = <...>; }`, which is what you have access to when you call `overridePackage`:
```
obj.overridePackage (output: self: super: { args = super.args // {b = self.val.a;}; })
```
From the outside, a user of a package[-set] constructed via `makeOverridable` will see the nice "interface", that is, the typical derivation consisting of `{ name = ...; src = ...; ...etc... }`.

So far, I've only justified the separation of that inner fixpoint from the exposed interface, but I haven't justified passing around `output` yet (which, keep in mind, is that `{ name = ...; src = ...; ...etc... }` attrset mentioned in the last paragraph). Passing `output` is important when it comes to uses of `callPackageWithOutput`, as seen in the Haskell package set changes in this PR. The packages within `haskellPackages` need to refer to each other, so that means they either need to refer to the "behind-the-scenes" fixpoint (`{ args = <...>; val = <...>; }`) or they can use the intuitive projection thereof (that is, what the end user will see). I think it makes sense to thread through the latter; from the point of view of `haskellPackages` the inner `{ args = <...>; val = <...>; }` fixpoint is just an implementation detail of `makeOverridable`.

You can see where `output` is threaded through for the above purposes here:
```
  callPackageWithOutputWith = autoArgs: fn: args:
    let f = if builtins.isFunction fn then fn else import fn;
    in callPackageCommon (builtins.functionArgs f) autoArgs (output: args: _: f args output ) args;
```
`f args output` is where e.g. the resulting interface is pushed into the `haskellPackages` set.
