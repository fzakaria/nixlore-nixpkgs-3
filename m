From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perl::List-Compare: 0.39 -> 0.53
Date: Sat, 28 Jan 2017 17:54:22 +0000
Message-ID: <22234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22234
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Building nixos-unstable (http://hydra.hydra.prunetwork.fr/jobset/nixos/unstable-small#tabs-configuration) from fresh installed hydra without binarycache fails.

A dependency is missing : http://hydra.hydra.prunetwork.fr/build/83  and can't be fetched (file not found)

Something is strange in `perl-packages.nix`. Expected package version is 1.18 but fetch version is 0.39 https://github.com/NixOS/nixpkgs/blame/master/pkgs/top-level/perl-packages.nix#L389

###### Things done

- Built on platform(s)
   - [x] NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @rycee

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22234
base-commit: 23894b77a7cd09975d8eca76d6b3ecadeac3aa6c
