From: "jmitchell" <jmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vault: 0.8.1 -> 0.8.3
Date: Sat, 21 Oct 2017 20:54:19 +0000
Message-ID: <30664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30664
X-GitHub-Login: jmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

v0.8.1 doesn't support the `kv` backend described in the [mount a backend](https://www.vaultproject.io/intro/getting-started/secret-backends.html#mount-a-backend) documentation. After upgrading to 0.8.3 the new feature works as expected.

The `mkdir -p` addition is necessary because of [this upstream change](https://github.com/hashicorp/vault/pull/3288).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip --against b591b5cf5b4c1684404bfacb04b8449eb651c378"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @rushmorem @offline @pradeepchhetri

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30664
base-commit: 2f3786e7ef1b246988136089b63d922f627aa7bc
