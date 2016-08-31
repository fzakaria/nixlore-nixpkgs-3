From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packages potentially breaking version parsing
Date: Wed, 31 Aug 2016 14:07:52 +0000
Message-ID: <18162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18162
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

According to the [Nix source](https://github.com/NixOS/nix/blob/6bd2c7bb386de16310fa5534275e6e638be60862/src/libexpr/names.cc#L14-L18), the 'version' of a package is determined from the name as follows:

> Parse a derivation name. The `name` part of a derivation name is everything up to but not including the first dash _not_ followed by a letter. The `version` part is the rest (excluding the separating dash).

... however, there are currently various packages that violate this pattern - for example, the various `git-` versions. One example is `velox-git-2015-11-03`, which should be parsed (according to the package author's intentions) as:
- **Name:** `velox`
- **Version:** `git-2015-11-03`

... but is instead parsed as:
- **Name:** `velox-git`
- **Version:** `2015-11-03`

This problem has two consequences:
- Tools that attempt to parse the version of a package according to the rules described in the source, will get back the wrong package names/versions.
- _Removing_ the `git-` prefix for a package (whether to fix this issue, or because a package switches to 'real' versioned releases), might result in upgrades breaking - `velox-git` and `velox` would be considered to be different packages, and even if the `git` prefix were to be ignored internally, `2015-11-03` might still be considered a higher version than for example `1.2`.

I'm not sure whether the solution here is in changing the parsing rules, or in changing the package names. For example - if a `git` prefix were not available for use, how would one package unversioned releases that come straight from Git?

(EDIT: I was just pointed at the existence of the [package naming guidelines](http://hydra.nixos.org/build/39511076/download/1/nixpkgs/manual.html#sec-package-naming). Should this not be amended to call them rules rather than guidelines? As it stands, it's not obvious at all that there are technical consequences to not following them...)
### Steps to reproduce

A full listing of affected packages due to the `git` prefix can be obtained as follows:

```
nix-env -qaP | grep '\-git\-'
```

... however, there may be other version prefixes that I am not aware of, that have the same issue.
## Technical details
- System: 16.03.1242.c5cbda2 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 6.03.1242.c5cbda2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18162
