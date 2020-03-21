From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Sat, 21 Mar 2020 20:18:25 +0000
Message-ID: <83104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83104
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR picks up #47636. It changes the `nix.buildMachine` option from an attribute set to a submodule, with documentations and examples per option.

A couple of thoughts:

1. The sshKey option is a secret path, which there is no good solution for so far. See #78640
2. There's no assertion to check for presence of both `system` and `systems` at the same time, because I couldn't figure out how to do assertions per module nicely :) I guess it's an artifact anyways that there are even two options for this, I'd rather deprecate `systems`, and type `system` as str or listOf str, expecting the former to cover basically all cases.
3. As per [this suggestion](https://github.com/NixOS/nixpkgs/pull/47636#discussion_r222029830), I put the features variables an enum, and added an "extra" option that allows freeform features. The idea is to have a somewhat curated list of commonly used names where typos can't happen, and move special ones to their own option.

Ttested this locally, works as expected :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83104
base-commit: 50da2471c21b317cafc64de2753afeb6ee4bb2fe
