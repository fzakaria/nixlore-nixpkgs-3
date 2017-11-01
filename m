From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] CODEOWNERS: fix path notation
Date: Wed, 01 Nov 2017 18:19:20 +0000
Message-ID: <31101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31101
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This format uses the path matching algorithm as the .gitignore format.

The paths need to be prefixed with a / to become absolute, otherwise it
will match all of these files.

The paths will also match any of the sub-paths by default so it's not
necessary to use the `*` like in bash globbing.

###### Motivation for this change

I noticed that @nbp was marked as a codeowner on one of my PRs because he's owning /default.nix. This is probably not what he wants.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31101
base-commit: 09dd5c6b09aafe5a276f601253bb4470b84f00e7
