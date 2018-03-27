From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firmwareLinuxNonfree: 2018-01-04 -> 2018-03-20
Date: Tue, 27 Mar 2018 19:33:15 +0000
Message-ID: <37930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37930
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking to use newer ath10k_pci firmware for my XPS 9560 laptop,
the newer firmware seems to resolve long-standing problems with
disconnects / firmeware crashing, although may require significant
testing (days, weeks) before and after to confirm.

Commit log for linux-firmware from updated revision: https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/log/?id=44476f2465dac9c22bce90da66e86b2b56ba34f0

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
Not sure what our usual policy is re:testing these firmware updates,
suggestions welcome on that front.

Probably should get at least one iwlwifi user to check things out?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37930
base-commit: dddf0314bc0b08e863628ab756ffe37c20f1985a
