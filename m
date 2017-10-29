From: "ylwghst" <ylwghst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ungoogled-chromium: init at 58.0.3029.110-1
Date: Sun, 29 Oct 2017 02:02:04 +0000
Message-ID: <30916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30916
X-GitHub-Login: ylwghst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This Chromium contains very interesting patches improving privacy, removing Google integrations and services brought by https://github.com/Eloston/ungoogled-chromium

> ungoogled-chromium is a set of configuration flags, patches, and custom scripts. These components altogether strive to accomplish the following:
>
>- Disable or remove offending services and features that communicate with Google or weaken privacy
>- Strip binaries from the source tree, and use those provided by the system or build them from source
>- Add, modify, or disable features that inhibit control and transparency (these changes are minor and
do not have significant impacts on the general user experience)

I slightly modified nix declarations from generic chromium package available in master to be able to get and build the older release of chromium source code used by ungoogled-chromium project together with ungoogled-chromium patches.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/30916
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
