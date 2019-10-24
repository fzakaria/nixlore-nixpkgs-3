From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] protobuf: add version 3.10
Date: Thu, 24 Oct 2019 03:41:35 +0000
Message-ID: <71889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71889
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Attempt to bump tensorflow-tensorboard to version 2.0

###### Things done

Protobuf on its own functions normally and passes its test suite. That said, I noticed that the python module fails its own test suite for any python-protobuf-3.x package. Can someone else confirm? This PR implicitly adds the protobuf 3.10 python package.

On the python side, I will note that tensorflow-tensorboard-2.0 tests pass using protobuf-3.10 -- this test suite should have heavy dependence on protobuf and might be a good proxy(?)

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc (no maintainers exist for protobuf)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71889
base-commit: 8b0beaedd2efe8207c9bb28b5fab20c176a6d8e3
