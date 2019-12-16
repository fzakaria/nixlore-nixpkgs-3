From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Make python interpreters manylinux aware
Date: Mon, 16 Dec 2019 12:31:13 +0000
Message-ID: <75757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75757
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Following up on https://github.com/NixOS/nixpkgs/pull/73866 this PR makes python interpreters announce manylinux compatibility when actually necessary (ie when a manylinux package is a build input). The way this works is:

- manylinux packages set `NIX_PYTHON_MANYLINUX` in a setupHook
- Python interepreters have a `_manylinux.py` file that checks the presence of the environment variable and its value and set the support level accordingly

###### Things done
- Tested in combination with current work on https://github.com/nix-community/poetry2nix

----

Abandoned in favor of  #75763

@FRidh @andir and me had a short chat on irc and agreed that the easiest way forward is to drop the `_manylinux.py` files completely. With the file gone pip will instead assume compatibility by default. It is now up to the user to select an appropriate manylinux package and add it to the respective derivation to ensure that all libraries required by the standard are available.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75757
base-commit: 3e046ee556190a833cb9583166b25193e8ee1f0c
