From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage: use fix' to allow deep overriding of `pkgs` from within Nixpkgs
Date: Fri, 20 Jul 2018 06:58:44 +0000
Message-ID: <43828.c406507366@nixpkgs.nixlore.dev>
In-Reply-To: <43828@nixpkgs.nixlore.dev>
References: <43828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43828#issuecomment-406507366
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @nbp. Let's see if I understand this.

The following expression represents `all-packages.nix`. Instead of using `self: pkgs:` we use here `self: super` as we commonly use when talking about fix-point. In this example, the package set with Sage dependencies `sageDeps`is added directly in `all-packages.nix`. We list packages already defined in `all-packages.nix` but we override them using the expressions in this `sageDeps` set.
```nix
self: super:

{
  sageDeps = (super.sageDeps or {}) // {
    foo = super.foo.overrideWith self.sageDeps;
    # take foo from self.sageDeps.foo instead of self.foo
    bar = super.bar.overrideWith self.sageDeps;
  };
}
```
Because having to write `overrideWith self.sageDeps` for every package is quite verbose, you show in your next example how to use `mapAttrs`. We could use that in the first example:
```nix
self: super:

{
  sageDeps = let scope = self.sageDeps; in lib.mapAttrs (n: v: v.overrideWith scope) 
  ((super.sageDeps or {}) // {
    foo = super.foo;
    # take foo from self.sageDeps.foo instead of self.foo
    bar = super.bar;
  });
}
```

Now, I want to call a package. Typically I would use `callPackage` for this. In your second example you use `callPackages import`. What is that for?

## Example

I would very much like to see an example representing three files:
- `all-packages.nix`
- `package-set.nix` which is called by `all-packages.nix`
- `package.nix` which is called by `package-set.nix`

Let's see how we could do that.

### `all-packages.nix`
```nix
self: pkgs:

{
  packageSet = let scope = packageSet; in lib.mapAttrs (n: v: v.overrideWith scope) 
  ((pkgs.packageSet or {}) // callPackage package-set.nix { });
}
```
### `package-set.nix`
Note we need to be able to access items in this set as well.
```nix
{ pkgs }:

{
  # Override package explicitly with given parameters
  foo = pkgs.foo.override { ... };
  # Call our package
  bar = pkgs.callPackage package.nix { };
  # Explicitly include a version of an existing package that uses
  # our overridden package set
  foobar = pkgs.foobar;
}
```
### `package.nix`
```nix
{ ...
}:

stdenv.mkDerivation {
  ...
}
```

@nbp could you check this example and improve in-place?
