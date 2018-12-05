From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] reptyr: 0.6.2 -> 0.7.0
Date: Wed, 05 Dec 2018 04:47:00 +0000
Message-ID: <51552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51552
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update reptyr to the latest version. This release adds support for `aarch64-linux`, and removes the need for the build system workarounds.

###### Things done

I added `aarch64-linux` to the supported platforms and also explicitly listed all the supported ARM platforms. I changed it to use `lib.platforms.arm` in #51259, but since then I decided that it would probably be better to explicitly list out the supported platforms, since reptyr would not work on `aarch64-freebsd` (hypothetically - we currently don't support that system), but it would be part of `lib.platforms.arm`.

I also enabled the tests.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51552
base-commit: 3ebdd65ad7b2a4d810f271b20b7e69e0fb0e7151
