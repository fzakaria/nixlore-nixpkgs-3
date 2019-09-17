From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhancing `lib.makeScope`
Date: Tue, 17 Sep 2019 15:01:14 +0000
Message-ID: <68967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68967
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested in enhancing `lib.makeScope` or adding similar functions with more features.
I have three features in mind:

- Splicing for scopes that contain both build and host derivations
- Member access control (public, private, etc.)
- Ability to override ancestor scopes

I seek your thoughts on the features themselves and whether they belong in Nixpkgs. Nixpkgs does not use scopes heavily, so these features may be overkill.

For reference, here is `lib.makeScope`: https://github.com/NixOS/nixpkgs/blob/83686eb1fbab85a8631e28ae9c2517deb2380a80/lib/customisation.nix#L185-L204

### Splicing

Currently, scopes created with `lib.makeScope` are not spliced. If one member of a scope depends on another member of that same scope as a native build input, it cannot resolve that dependency directly through `callPackage`. As a workaround, I've been using `buildPackages` to indirectly resolve such dependencies (e.g. referring to `buildPackages.myScope.myPackage` from within `myScope`).

I've come up with an unsatisfying but useful version of `lib.makeScope` which splices using the top-level `pkgs${offset}${offset}` attributes. As arguments, it takes a function for accessing its own result from the current scope, and a normal scope function:

```nix
{ lib, splicePackages, __splicedPackages, newScope }:

let
  compose = f: g: x: f (g x);

in {

  makeSplicedScope =
    let
      splicePackagesAt = ix: splicePackages (lib.mapAttrs (lib.const ix) {
        inherit (__splicedPackages)
          pkgsBuildBuild pkgsBuildHost pkgsBuildTarget
          /* pkgsHostHost not implemented */ pkgsHostTarget
          pkgsTargetTarget
          ;
      } // {
        pkgsHostHost = {};
      });

      makeSplicedScopeWith = newScope: ix: f:
        let
          self = f self // {
            newScope = scope: newScope (splicePackagesAt ix // scope);
            callPackage = self.newScope {};
            overrideScope = g: makeSplicedScopeWith newScope ix (lib.fixedPoints.extends g f);
            makeSplicedScope = ix': makeSplicedScopeWith self.newScope (compose ix' ix);
          };
        in self;

    in
      makeSplicedScopeWith newScope;

}
```

In the example usage below, `foo` and `bar` are spliced within `myScope`, so `foo` can use `{ bar }: { nativeBuildInputs = [ bar ]; }` as it would in the top-level Nixpkgs scope.

```nix
let
  myScopeFn = self: with self; {
    foo = callPackage ./foo.nix {};
    bar = callPackage ./bar.nix {};
  };
in self: super: with self; {
  myScope = makeSplicedScope (x: x.myScope) myScopeFn;
}
```

I believe that the splicing of scopes can be accomplished in a way which does not require passing the scope's path from its parent's top-level, but I haven't found one yet.

### Member access control

Features to organize scope members would allow for finer-grained access to members and more precise overriding. I'm not proposing that the definition of `makeScope` presented in this section should replace `lib.makeScope`. I'm only using it to illustrate some ideas.

The following definition of `makeScope` organizes scope members into three classes: public, protected, and private. Members defined at the scope function's top-level are public. Those specified within the `_protected` (resp. `_private`) attribute are protected (resp. private). The resulting scope attrset contains, at its top-level, all public members, the attributes added by `makeScope` (e.g. `callPackage`), and an attrset at `_public` (resp. `_protected`, `_private`) containing only the scope's public (resp. protected, private) members.

All members (public, protected, and private) are available to the scope via its `callPackage` function. However, only public and protected members are available via descendant scopes' `callPackage` functions.

```nix
{ lib }:

{

  makeScope = newScope: f:
    let
      raw = f self;
      _public = builtins.removeAttrs raw [ "_protected" "_private" ];
      _protected = raw._protected or {};
      _private = raw._private or {};
      extra = {
        newScope = scope: newScope ( _public // _protected // // scope);
        callPackage = newScope (_public // _protected // _private // extra);
        overrideScope = g: makeScope newScope (lib.fixedPoints.extends g f);
      };
      self = _public // extra // {
        inherit _public _protected _private;
      };
    in self;

}
```

Better organization of scope members prevents issues like https://github.com/NixOS/nixpkgs/pull/68525.

The example below illustrates another benefit of member access control:

```nix
{ makeScope, newScope }:

{

  myScope = makeScope newScope (self: with self; {

    _private.stdenv = callPackage ./my-stdenv.nix {};

    # foo uses modified stdenv
    foo = callPackage ./foo.nix {};

    myChildScope = makeScope newScope (self: with self; {
      # bar uses normal stdenv
      bar = callPackage ./bar.nix {};
    });

  });

}
```

### Ability to override ancestor scopes

This feature is easier to explain. If scope attrsets provided access to their ancestors, perhaps via a `_parent` attribute, ancestors could be modified using their `overrideScope` attributes. This would allow for precise overriding in deeply-nested scenarios.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68967
