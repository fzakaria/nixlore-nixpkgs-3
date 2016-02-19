From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: poor man's nix-option via package argument names
Date: Fri, 19 Feb 2016 17:49:14 +0000
Message-ID: <13132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13132
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we don't have a way to discover available package options in nixpkgs. Usual way is to grep `all-packages.nix` or to look into package directly. A [discussion](https://github.com/abbradar/nixpkgs/commit/c6f143307c10ca4ecf448c523267bc37fa10299e#commitcomment-16208438) about the place of package flags together with some earlier thoughts inspired me to think of this: we don't have any typing nor we have a way to mark package arguments as "options" -- arguments are just, well, arguments. I.e. we don't have any way to distinguish `pam` the dependency from `withPam` the Boolean flag.  ...Or do we? All flags do have something in common -- they have a _name_. We also have a loose naming policy of calling all package configuration flags `withFoo` or `enableFoo`. So, I propose this:

1) Enforce a policy to name those flags consistently with some prefix.
2) Make a `nix-option` tool which would, given an overridable derivation (that is, output of `makeOverridable` function) would print all such options for it with current setting. Example:

```
> nix-option -A uwsgi ~/nixpkgs
Package uwsgi-2.0.11.2 has 2 options:
* withPAM = true
* withSystemd = true
```

Notice that it would print current value, that is, if the package was overridden in `all-packages.nix` or somewhere else the end result would be visible in the output.

What do you think of this? It sounds somewhat hacky, and quite possibly there's some better way that I haven't thought of...

cc @zimbatm (because of discussion)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13132
