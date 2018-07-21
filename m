From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage: use fix' to allow deep overriding of `pkgs` from within Nixpkgs
Date: Sat, 21 Jul 2018 10:39:10 +0000
Message-ID: <43828.c406787032@nixpkgs.nixlore.dev>
In-Reply-To: <43828@nixpkgs.nixlore.dev>
References: <43828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43828#issuecomment-406787032
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, I want to call a package. Typically I would use `callPackage` for this. In your second example you use `callPackages import`. What is that for?

This is an example short-cut for a new package definition.

For the example you are looking for, putting things in a different file involve some extra naming, and you should not just give one argument to the `package-set.nix` file because then you confuse the `nixpkgs` fix-point from the `rec`-like fix-point. For the following example, I will name them differently but follow the same order as expected by `all-packages.nix`.

(side-note: Why is `callPackage` taken from the nixpkgs fixpoint ... sounds like somebody did not listen to my talk about the things that should be avoided.)

## all-packages.nix
```nix
# There is no super argument to all-packages.nix, which is a shame as this is not a proper overlay.
rec_: fixPkgs: # today named `self: pkgs:`

{
  packageSet =
    # This does not include (super.packageSet or {}) because we have no `super`.
    # The last fixPkgs, should be the `super` attribute of all-packages.nix for 
    let raw = import ./package-set.nix fixPkgs rec_ fixPkgs; in
    # overrideWith fixPkgs.___ such that overlay modification of packageSet.foo
    # are visible by packageSet.foobar.
    lib.mapAttrs (n: v: v.overrideWith fixPkgs.packageSet) raw;
}
```

## package-set.nix
```nix
# We need this extra argument because instead of making an overlay as I suggested in the previous
# example, we are making it part of all-packages.nix, which implies that all packages added in
# all-packages.nix are not (supposed to be) available from the super attribute. Also, it comes from
# the nixpkgs fix-point today, using `override` or `overrideWith` might lead to an infinite loop later.
self: allPkgs: super:

let
  inherit (super) callPackage;
in

{
  # Override package explicitly with given parameters
  foo = allPkgs.foo.override { enableToto = true; };
  # Call our package
  bar = callPackage package.nix { };
  # Expect foo and bar as inputs. With the mapAttrs from all-packages.nix, the foo and bar
  # would be overwritten with the foo and bar from this set.
  foobar = allPkgs.foobar;
}
```
