From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boot tests: don't use globbing
Date: Mon, 22 Jul 2019 10:47:31 +0000
Message-ID: <65259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65259
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix boot tests without resorting to shell-in-Perl injection. See also https://github.com/NixOS/nixpkgs/pull/65214.

###### Things done

Ran the following tests:
* tests.boot.biosUsb.x86_64-linux
* tests.boot.uefiUsb.x86_64-linux
* tests.boot.uefiCdrom.x86_64-linux
* tests.boot.biosCdrom.x86_64-linux
* tests.boot.uefiNetboot.x86_64-linux
* tests.boot.biosNetboot.x86_64-linux

Combined testing with https://github.com/NixOS/nixpkgs/pull/65212:
* tests.installer.simple.x86_64-linux
* tests.bittorrent.x86_64-linux

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65259
base-commit: d2144755a41be5e6c866686aabbfb0d4dd79392c
