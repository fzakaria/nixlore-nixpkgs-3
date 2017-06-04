From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] erlang: refactor to generalize Erlang/OTP derivations
Date: Sun, 04 Jun 2017 19:51:42 +0000
Message-ID: <26381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26381
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR does not change anything feature-wise, and instead aims at unify how different Erlang versions are built.

This is a subset of https://github.com/NixOS/nixpkgs/pull/17240 (and is a heavily-inspired re-implementation of it). It contains:
- move all Beam packages into beam-packages.nix file which lives by the side of all-packages.nix;
- deduplicates contents of pkgs/development/interpreters/erlang/R{16-19}.nix into a generic builder;
- supports OTP build features like odbc- and javasupport

It does not contain:
- a fixpoint to build Erlang packages using different OTP versions;
- Elixir generalization;
- LFE generalization.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/cc @LnL7 @ankhers @ericbmerritt @yurrriq

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26381
base-commit: 425bc07d435face36888b2f4d244e93370081156
