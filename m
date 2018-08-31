From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] some `recurseIntoAttrs` hackery
Date: Fri, 31 Aug 2018 04:18:37 +0000
Message-ID: <45841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45841
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### What?

Apply this, put `{ recurseIntoAttrs = [ "all" ]; }` into your `config.nix`, do `nix-env -qa`/`nix search`, see _all_ the packages (or, alternatively, consume all the memory and crash).

###### Motivation for this change

1) I wanted to have a nice way to force `nix-env -qa` to list _all_ the packages for measurements and to toggle that feature on and off for package subsets.
2) I wanted metrics.nix to count packages.

I started making it specifically for https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-414062763, but, I think, it turned out to be generally useful by itself.

I made `dontRecurseIntoAttrs` as a joke to guide myself via search, but now kinda like it too.

###### Things done

- [X] It's a noop.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45841
base-commit: 788cab1ae7c58d900e30a0f6f1429d0599bacfa3
