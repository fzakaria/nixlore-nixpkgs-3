From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: introduce `config.pythonPackageOverrides` for proper overrides
Date: Sun, 13 May 2018 16:12:34 +0000
Message-ID: <40417.c388637987@nixpkgs.nixlore.dev>
In-Reply-To: <40417@nixpkgs.nixlore.dev>
References: <40417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40417#issuecomment-388637987
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but when somebody says "RFC" I can only hear "please, go away". Especially when the whole change is less than ten lines of code (duplicated four times because there are four almost identical python expressions).

If you have some technical arguments against this style I'd like to hear them out. If you think we should fix Haskell infra instead, I'm would be ok with that. But if not I outlined why I prefer Haskell style above (it can express everything I can come up with and it is simpler).

I'd like to be able to do

```nix
whateverPackages.(override (self: super: {
  ...
})).whateverWithPackages (pkgs: with pkgs; [ foo bar ])
```

for everything I use and I'll make my branch (and very likely SLNOS) use this style regradless.

E.g. I'd like Emacs to use exactly this style too (/cc @matthewbauer and @ttuegel).

> impure

Normal `nix` evaluations look at config files and hence are is impure too.

> should `config` be used, or overlays?

These are orthogonal. `config` does global things (and also use-flags in SLNOS), overlays override selected derivations.

I agree that there's some intersect in `packageOverrides` and I too prefer to replace those with overlays, but those options can only be removed from `config` after all package subsets like `pythonPackages`/`haskellPackages` get a way to override for all versions of the interpreter/compiler.

E.g. I'm ok with deprecating `packageOverrides` after we have something like

```nix
pythonPackagesFor = ...

python2Packages = pythonPackagesFor python2;
```

and can override with something like

```nix
nixpkgs.overlays = [ (self: super: {
  pythonPackagesFor = super.pythonPackagesFor.override {
    overrides = self: super: {
      foo = super.foo.override {
        bar = false;
      };
    };
  };
})]

Btw, if we rewrite the whole nixpkgs into this style then you won't really need the `config`, because you could then just `.override` the top-level package set itself with something like

```nix
nixpkgs.pkgs = (import ../default.nix {}).override {
  allowUnfree = true;
};
```
