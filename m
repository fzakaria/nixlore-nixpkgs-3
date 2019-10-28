From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cryptopp: 5.6.5 -> 8.2.0
Date: Mon, 28 Oct 2019 21:46:05 +0000
Message-ID: <72199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72199
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Poor thing was unmaintained _and_ ignored by `nixpkgs-update` bot because of its convoluted version declaration.
I've added myself as maintainer and made `version` a simple var.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-review`
  --> I've built many reverse-deps but **not** `scylladb` and `ceph` yet
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

###### Closure size
```console
$ nix path-info -Ssh
/nix/store/wfny8i467jn129h14q6s5dzidpkk9aah-crypto++-5.6.5        12.1M   44.4M
/nix/store/y2gf42wcj64qz92pak53m9c8v9jbcndh-crypto++-8.2.0         8.3M   40.6M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72199
base-commit: 66b7ad13c9c65fdd7610e564fcc82fe5eea8aaf6
