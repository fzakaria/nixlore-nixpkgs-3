From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] heroku: 3.43.12 -> 3.43.16
Date: Wed, 01 Feb 2017 10:49:18 +0000
Message-ID: <22341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22341
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is the last version of the deprecated client but using the latest CLI.

We also lose the broken fhs wrapper script because the CLI is now compiled instead of just downloading the binary.

Fixes: #15262 and #20752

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
GitHub: https://github.com/NixOS/nixpkgs/pull/22341
base-commit: bd613c20f42e62dea8681724f6217bb2915e3bdc
