From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [WIP] nixos/systemd-boot: boot counting and automatic fallback
Date: Fri, 03 Apr 2020 18:49:35 +0000
Message-ID: <84204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84204
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This draft PR adds support for `systemd-boot` "automatic boot assessment".
For background information, please first read the following document: https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/

Setting `boot.loader.systemd-boot.counters.enable = true` enables this optional functionality.
Since what a "successful boot" exactly means is somewhat context dependent, systemd provides `boot-complete.target` which serves as a synchronization point that an end user could order necessary services before. The boot entry will be marked as successfully booting only if this target succeeds.
For unattended boots, there are some other potentially useful options such as adding `panic=1` to `boot.kernelParams` or setting `FailureAction=reboot` for certain necessary services. However, these are end-user concerns that are somewhat orthogonal to boot counting and automatic fallback, and they probably do not belong in this PR.

This is a draft PR, as there are a few issues that still need to be resolved:
 - [x] The menu entries appear to be ordered incorrectly upstream: https://github.com/systemd/systemd/issues/15256 _(fixed upstream, should be in v246)_
 - [ ] The `systemd-boot` test needs a writable boot disk (since boot counters are state included in the entry filenames). I have a hack enabling this, which should be cleaned up somehow.
 - [ ] Documentation is needed

---

_(edit: the issue below has been resolved to my satisfaction)_

Perhaps the biggest current issue which could use some feedback on is how we set the "default" for `systemd-boot`. Normally, `systemd-boot-builder.py` sets the `default` entry in `loader.conf`. The logic in `systemd-boot` means that this entry would always be selected--overriding anything having to do with boot counters. I've disabled setting `default` in this draft PR, and so `systemd-boot` should select the latest generation which does not have 0 tries left. However, this would break the ability for the user to switch back to a previous generation, which is clearly undesirable. Perhaps we need to further patch `systemd-boot` to use `default` only if it has remaining tries left, and otherwise select the latest generation with remaining tries left.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84204
base-commit: e8a3c739bdb4224eb7658fc3bb0e97a777ad82c7
