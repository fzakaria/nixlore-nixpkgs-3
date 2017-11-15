From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: add isInStore and isPath, slighly change isStorePath
Date: Wed, 15 Nov 2017 21:11:37 +0000
Message-ID: <31715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31715
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- isStorePath now returns true for paths
- isPath returns true only when the type of value is path
- isInStore just asserts that the path is prefixed with store dir

###### Motivation for this change

Groundwork for https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-344681430

This adds better tooling to differentiate between string and path types. Also allows to see if path is in nix store or just a regular one.

I plan to add docs once we agree this is a good idea.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31715
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
