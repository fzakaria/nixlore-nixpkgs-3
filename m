From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kirigami: add pre-release v2
Date: Fri, 30 Dec 2016 02:56:59 +0000
Message-ID: <21511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21511
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

kirigami: add version 2 pre-release to get ready for applications needing kirigami 2

As both version 1 and 2 will co-exist for some time, we keep them as kirigami_1 and kirigami_2 with 1 as the default.

@ttuegel, couple of questions:

1. do you want this split into 2 different PRs as we are both adding qtquickcontrols2 and kirigami2? They are both minor changes...
2. kirigami2 requires qt 5.7 - how do we express this dependency?


###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21511
base-commit: 5f1ebf8ff41c62ca755eb9274a89118494d99574
