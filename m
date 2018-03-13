From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] metrics: fixup sed expr to work with Nix 2
Date: Tue, 13 Mar 2018 03:42:02 +0000
Message-ID: <36896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36896
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently metrics job fails, which is blocking the unstable channel.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

EDIT: fixed zed in https://github.com/NixOS/nixpkgs/commit/708e3fb160ad7f7e5fc1e126c26293ce618ded4f

---

Currently still fails on one of the items due to some problem in node-env.nix missing 'libtool',
which is mentioned in recent commits so hopefully will be fixed soon, and maybe has already :).

Here's the error, FWIW:
```
  error: anonymous function at /nix/store/q6gd10jvcr0gp8w2c5nrr00jz596drdy-nixpkgs/pkgs/development/node-packages/node-env.nix:3:1 called without required argument 'libtool', at /nix/store/q6gd10jvcr0gp8w2c5nrr00jz596drdy-nixpkgs/pkgs/applications/editors/zed/node.nix:8:13
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36896
base-commit: 708e3fb160ad7f7e5fc1e126c26293ce618ded4f
