From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Sat, 17 Jun 2017 15:41:16 +0000
Message-ID: <26668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change introduces a fixpoint, which allows to do deep override when
building packages defined in pkgs/development/beam-modules/default.hex.
This allows to provide beam.packages.erlang{,R16,R17,R18,R19} which
contains the same packages built with different Erlang/OTP versions.

Top-level attribute beamPackages points at beam.packages.erlangR18, the
same applies to other top-level Erlang packages.

###### Motivation for this change

This is a continuation of https://github.com/NixOS/nixpkgs/pull/26381 based on https://github.com/NixOS/nixpkgs/pull/17240/

This does not yet generalize Elixir nor LFE interpreters.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip --against 9fb87f9c9d0eaeb97773e53e3740231d52b1104f"` while being at  9f7ae27361b71fe94af88bd165da47df8fe1c1a4
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review pr 26668"`
- [x] Tested execution of *many* binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @LnL7 @ericbmerritt @yurrriq @ankhers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26668
base-commit: 10c2f39df0d94204bb9fe1197e2d7bce95a48657
