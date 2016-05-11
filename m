From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ccacheStdenv: inherit lib output from wrapped gcc
Date: Wed, 11 May 2016 04:50:02 +0000
Message-ID: <15378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15378
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Fixes #15092; I'm able to succesfully evaluate the `rustUnstable` derivation now (although it fails building while running the tests, but that's another matter).

Huge shoutout to nix-repl for making it possible to cut through all of the stdenv.cc.cc etc. nesting and quickly find where I needed to make a change without learning how all the layers of the stdenv (and ccache) wrapping infrastructure works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15378
base-commit: 23f1659ab2cbe06c772c927a9fc8b4d7c2024dbc
