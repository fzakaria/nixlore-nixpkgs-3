From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sudo: explicitly disable tmpfiles.d to fix build on Linux
Date: Mon, 12 Feb 2018 03:26:06 +0000
Message-ID: <34869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34869
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
If we're building on a Linux with systemd, then the configure script will attempt to autodetect it and set this flag, which will attempt to write a file into the directory at `/usr/lib/tmpfiles.d`, which we may not have permission for and may conflict with the host.  This PR explicitly disables it.

This should have no affect on NixOS, where the directory does not exist.

For reviewers, [here's][1] the relevant code in sudo's `configure.ac`.

[1]: https://github.com/millert/sudo/blob/SUDO_1_8_22/configure.ac#L1518-L1528

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34869
base-commit: 96ce689bcba1fb5504c303f41f224b908033d83b
