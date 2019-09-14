From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimPlugins.colorizer: init at 2018-06-16
Date: Sat, 14 Sep 2019 22:11:49 +0000
Message-ID: <68822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68822
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[colorizer](https://github.com/lilydjwg/colorizer) is _extremely_ helpful when working with CSS and other files that may contain many different hex colors.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md (https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
___
###### Testing
I tested this package by adding it to my user packages with the steps indicated [here](https://nixos.wiki/wiki/Vim#Add_a_new_custom_plugin_to_the_users_packages).  Is this sufficient?

Another minor note: only the `buildVimPlugin` usage matches the wiki example, as I am using home-manager to manage vim plugins for neovim.
___
###### In Use
![2019-09-14_18:03:21](https://user-images.githubusercontent.com/1847524/64914089-1bf9fb80-d71a-11e9-836f-c08539c1d46a.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68822
base-commit: 1e056713d58cb732090183f92a869ce5c5b62215
