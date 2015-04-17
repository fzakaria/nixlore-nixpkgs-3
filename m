From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meta priority is ignored
Date: Fri, 17 Apr 2015 11:26:24 +0000
Message-ID: <7425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7425
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I tried modifying `scala/default.nix` in my nixpkgs clone to add

`priority = "10";``

inside the `meta` set (as [mentioned in the manual](https://nixos.org/nixpkgs/manual/#idm140737318982464)), to avoid conflict with `fsharp`'s `fsc`.

But after reinstalling scala, in my `~/.nix-profile/manifest.nix` there's no priority value set.

I also tried by overriding the package, with the following in my config.nix:

```
scala = pkgs.stdenv.lib.overrideDerivation pkgs.scala (oldAttrs: {
  meta.priority = "10";
});
```

or

```
scala = pkgs.stdenv.lib.overrideDerivation pkgs.scala (oldAttrs: {
  meta = {priority = "10";};
});
```

But this only gives me a `error: cannot coerce a set to a string`

I can obviously workaround this by `nix-env --set-flag priority 10 scala` which will indeed correctly update my `~/.nix-profile/manifest.nix`, but this is less than ideal, since it's stateful and thus harder to automate

Btw, `nix-env --help` says

> If there are multiple derivations matching a name in args that have
>            the same name (e.g., gcc-3.3.6 and gcc-4.1.1), then the derivation
>            with the highest priority is used. A derivation can define a
>            priority by declaring the meta.priority attribute. This attribute
>            should be a number, with a higher value denoting a lower priority.
>            The default priority is 0.

But I suspect that the default might in fact not be 0:

[this](https://github.com/berdario/dotfiles/commit/b86590e6f7f596b7c7bf9d1d9271a025b5573559#diff-3cd6f6e3b6e4c2ea1695765d4b707c63) is the change that I've done in my configuration deployment to handle this issue, and by setting `fsharp` priority at 1, I get its `fsc` installed instead of scala's... thus the latter default priority is surely lower (a bigger number) than 1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7425
