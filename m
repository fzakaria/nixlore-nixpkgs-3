From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mautrix-telegram: 0.6.1 -> 0.7.0
Date: Sat, 28 Dec 2019 12:52:33 +0000
Message-ID: <76603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76603
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates `mautrix-telegram` to [0.7.0](https://github.com/tulir/mautrix-telegram/releases/tag/v0.7.0).
The dependency `mautrix-appservice` was updated to [0.4.0](https://github.com/tulir/mautrix-python/releases/tag/v0.4.0) and was renamed to `mautrix`.

:warning: The license of `python3Packages.mautrix` changed from MIT to [MPL2](https://github.com/tulir/mautrix-python/commit/7c6f05e5a18cc932ccfb2f2bbf38dcb054d8261d).

---

Final notes:

* I'd wait with merging until @pacien took a look at this (as this PR will require changes in their mautrix-telegram-module PR)
* I'm currently running this on my HS on NixOS 19.09 (you need to update `python3Packages.telethon` to 1.10.9 in your fork to make it work).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @nyanloutre @pacien

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76603
base-commit: 818b08ff4a1c2f825879e7fd445ffc304bc633c7
