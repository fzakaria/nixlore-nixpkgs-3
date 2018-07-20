From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage: use fix' to allow deep overriding of `pkgs` from within Nixpkgs
Date: Fri, 20 Jul 2018 00:13:56 +0000
Message-ID: <43828.r138894720@nixpkgs.nixlore.dev>
In-Reply-To: <43828@nixpkgs.nixlore.dev>
References: <43828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43828#pullrequestreview-138894720
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Using `packageOverride` in Nixpkgs should have been banned before, and identically for re-importing Nixpkgs within Nixpkgs evaluation.

You should not need a re-evaluation of Nixpkgs for doing this kind of operations.  What you are looking for is what the bootstrap mechanism should have been instead of being an additional fix-point, which is a duplicated and isolated sub-set of overriden packages within Nixpkgs fix-point.

You will have to add an `overrideWith` attribute to `makeOverridable`, which redo the argument intersection logic of `callPackageWith`.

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
