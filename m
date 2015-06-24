From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add pkgs.overridePackages
Date: Wed, 24 Jun 2015 21:02:52 +0000
Message-ID: <8490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8490
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rationale:
1. There's no way to override an already existing `pkgs` set, AFAIK.
2. If you want to import `<nixpkgs>` with an overridden `config.packageOverrides` you lose the `config.nix` overrides, unless you merge with the default config.

This is similar to what I'm doing with `gnome3.overridePackages` nowadays. It's very useful, and doesn't hurt the existing pkgs, but will help a lot when composing pkgs with third-party packages or making more complex overrides.

Compared to the `packageOverrides` it also defines a `self` parameter, which is quite usual nowadays, e.g. in most GNOME or Haskell. Because when doing overrides you might want to refer to the final overridden set, not only the old set.

I will write proper documentation in nixpkgs once it gets accepted.

cc @edolstra @domenkozar @peti @nbp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8490
base-commit: 449c14d20b838ffac64ab7d71d126d2a5d317e49
