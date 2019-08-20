From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] postman: 7.0.7 -> 7.6.0
Date: Tue, 20 Aug 2019 20:10:59 +0000
Message-ID: <67115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67115
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://www.getpostman.com/downloads/release-notes#changelog-linux-app-7.6.0

###### Things done
##### Major refactor
- This was primarily based on the GitKraken [expression](https://github.com/NixOS/nixpkgs/blob/7bc147a4966cfef5a27401c26ad1e8caddb9fc74/pkgs/applications/version-management/gitkraken/default.nix)
___
- Remove gnome2 (#39976)
  - Use pango instead of gnome2.pango
  - Remove gnome2.GConf
  - Remove gtk2-x11
- Add at-spi2-atk dependency
- Explicitly import packages rather than just pkgs or xorg
- Refactor patchelf to be more generic
- Use wrapGAppsHook
- Move libPath definition out of preFixup
- Remove dontPatchELF
- Remove unnecessary Postman binary, only use _Postman
___
###### Testing
- Open app
- Sent GET and POST requests and received responses
- Changed some settings
- Created a new collection
- Created a new request

Not experiencing any issues from the little I've tested so far.
___

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @xurei

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67115
base-commit: 60c9cecf408e05cfefc781ebd3d4c7f340bf6961
