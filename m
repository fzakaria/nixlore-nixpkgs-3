From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mnemosyne: move generated locale files to correct location
Date: Tue, 14 Feb 2017 15:01:15 +0000
Message-ID: <22794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22794
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It feels like a bit of a hack to move them after the install rather
than generating them in the correct spot in the first place, but this
fixes #12763.

###### Motivation for this change

Allows users to access the Mnemosyne settings window without errors and also allows them to change the locale.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) is always set to true in my config)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- **N/A** Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22794
base-commit: 79476a956cd1ac9e267ba1b419843fac7cd9dcc8
