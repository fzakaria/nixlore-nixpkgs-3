From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opensmtpd: 6.0.2p1 -> 6.0.3p1
Date: Sun, 03 Jun 2018 23:00:18 +0000
Message-ID: <41434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41434
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

No security updates that I can see in change log: https://www.opensmtpd.org/announces/release-6.0.3.txt.

This release introduces 'configurable sub-address delimiters' (which we had on Nix via a compile-time argument that has now been deprecated).

There's also a mention in the changelog: 'unplug filter code from the smtp engine'. Indeed, the patch that we use to specific `PATH_LIBEXEC` at runtime had a part for taking care of filters and that part seem to no longer correspond to anything in the code, so I've removed it from the patch.

I've also freshened up the rest of the patch file.

It'd be great if someone who runs an opensmtpd service could test this.

cc @joachifm @romildo @dtzWill @rickynils

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41434
base-commit: ea52ca64e8fe1553316f851cb8a4a542e8b120ad
