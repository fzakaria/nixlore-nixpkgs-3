From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/release-small.nix: disable predictable-interface-names test
Date: Thu, 19 Apr 2018 08:55:55 +0000
Message-ID: <39141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39141
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Remove `vm-test-run-predictableInterface-names-with-networkd` from `tested` job, as it failed non-deterministically due to a race condition (#39069), which kept the "small" nixos channels from updating.

This is a temporary fix and should be reverted after #39069 is fixed.

The failing test is also part of the `nixos:release-combined` hydra jobset (but not a constituent of `tested` there) so it will still be run and allow us to track the issue.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39141
base-commit: 12ce0db1bffb048fbf81a852aed7240aedc31757
