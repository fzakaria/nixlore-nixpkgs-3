From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] browserpass: 2.0.22 -> 3.0.1
Date: Sun, 31 Mar 2019 23:01:13 +0000
Message-ID: <58639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58639
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is a *incompatible* release, but I made this backwards compatible by including both the old and the new version in the package. People should already be able to update to this version, making the new version sit idly until the browser extension automatically updates in the following weeks, at which point the new version kicks in and the old one won't be needed anymore. Then we can remove v2 from the code.

As a consequence, this should be merged asap and backported to at least 19.03, such that the update gets to the channels before the browser extension auto-updates, otherwise it will break for everybody.

See https://github.com/browserpass/browserpass-native/issues/31 as well

Something that needs to be updated yet is the [home-manager module](https://github.com/rycee/home-manager/blob/master/modules/programs/browserpass.nix), ping @dermetfan

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size: 301MB -> 304MB
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58639
base-commit: 005fb92d32c9d5b636846ce30ae01aab81454161
