From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opensmtpd: missing pkgs in attribute
Date: Sun, 30 Oct 2016 10:38:12 +0000
Message-ID: <19991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19991
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

After the recent [Opensmtpd module refactorings](https://github.com/NixOS/nixpkgs/pull/19874) which explicitly uses `pkgs`, there is an occurrence of `${opensmtpd}` without it. This PR fixes it.

Without this fix NixOS cannot be rebuilt:

```
# nixos-rebuild boot 2>&1 | tee /var/tmp/nixos-rebuild.log
building Nix...
building the system configuration...
trace: types.optionSet is deprecated; use types.submodule instead
error: undefined variable ‘opensmtpd’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/mail/opensmtpd.nix:118:36
(use ‘--show-trace’ to show detailed location information)
```
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19991
base-commit: db537ed87d5620d4b1be5a8ff77dbb9ab645ef47
