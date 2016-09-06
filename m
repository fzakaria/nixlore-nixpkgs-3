From: "scolobb" <scolobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] adb-sync: Make `platforms` correspond to those of `androidsdk`
Date: Tue, 06 Sep 2016 22:01:03 +0000
Message-ID: <18375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18375
X-GitHub-Login: scolobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This commit limits the platforms supported by `adb-sync` to those supported by `androidsdk`, which is its main dependency.

This commit also prevents `adb-sync` from being built by Hydra (just like `androidsdk`) and should fix [these](http://hydra.nixos.org/eval/1290936?filter=adb-sync&compare=1290887&full=#tabs-still-succeed) build failures.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18375
base-commit: 6340b32e49745ac0777fe08f2a16aac62da91b5d
