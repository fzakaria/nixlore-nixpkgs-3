From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] goPackages: make it easier to automate updates
Date: Thu, 10 Mar 2016 17:52:46 +0000
Message-ID: <13819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13819
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a new PR based on the old #13701, which merged in ee3b295 and reverted in 7760d6e (see there for commentary re: process).

To restate what this does:
#### What this does

This moves revisions and checksums to a separate, machine readable (specifically, JSON) file.
#### Why?

Presently, we have to go chasing each dependency of each go package in order to update revisions. This requires opening a browser, going to each GitHub repo, looking at the commits and tags, think long and hard about which revision to choose, open a terminal and get the sha256, then plug the revision and sha256 back into the `go-packages.nix` file. I tried updating the `serf` package by hand, and that took almost 3 hours.

Ideally, a tool would provide a central way to pull the last couple commits and tags from each GitHub repo, and either completely automatically update the package set (or a given subset, like `serf` and it's closure), _or_ it would provide a UI for users that presents the revisions from upstream so you can make intelligent decisions about which revision to use (e.g. there are 4 new commits on master, but version 1.0.0 was tagged just a couple days ago... I think I'll go with tag).

However, this commit doesn't place a dependency on such tooling (in fact, none exists as of yet), so we can consider the design later.
#### Why JSON, and not Nix?

The Node and Haskell package sets are good examples of where we can update the whole package by regenerating the Nix expressions from scratch. That works for those ecosystems, because they have a culture of tagging releases. They also explicitly state their dependencies and the version bounds thereof. So, with minimal tweaks a separate file (e.g. `pkgs/development/haskell-modules/configuration-common.nix`) can extend the few troublesome packages with patches and such.

However, that doesn't work for Go packages. Go projects don't explicitly list their dependencies and version bounds. Go projects don't tag releases[1]. If we want to have any chance of updating Go packages in an assisted or automatic way, we need to know what revisions we currently package.
#### What this doesn't do
- This does not place a dependency on a particular auto-packaging tool.
- This does not make it any harder to update packages by hand.
- This does not change the currently packaged versions.
- This does not introduce massive rebuilds.
- This does not change any interfaces in a backwards incompatible way.
- This does not break any existing packages.

---

[1]: If you're unfamiliar with the Go ecosystem, I repeat: they don't tag releases. _They don't have any sort of package repository_, so they all pull from each other's  master and hope everything works out.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13819
base-commit: fa5210272374933e660ebccd61c91816a1a7a41c
