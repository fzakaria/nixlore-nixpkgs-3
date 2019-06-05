From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Wed, 05 Jun 2019 23:23:13 +0000
Message-ID: <62744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds a package and a module for the [matrix-appservice-discord][1] service.

[1]: https://github.com/Half-Shot/matrix-appservice-discord

###### Blockers / Things to get done

- [x] ~~Broken node packages due to bad tarballs: https://github.com/NixOS/nixpkgs/issues/62632~~
- [x] ~~Compilation fails with latest Typescript: https://github.com/Half-Shot/matrix-appservice-discord/issues/487~~
- [x] ~~Override config with environment variables: https://github.com/Half-Shot/matrix-appservice-discord/pull/485~~
- [x] ~~Wait for upstream to tag and release 0.5.1 (containing the patches above).~~
- [x] ~~Removal of app service registration (to protect the AS' token)~~
- [ ] ~~Serialisation of the config attribute set which contains `mkOverride` values (https://github.com/NixOS/nixpkgs/pull/63589#discussion_r299780638)~~ _Will be solved later by migrating to the types and writers defined in RFC42._

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62744
base-commit: fb13a1fc8dab1cbede12904d6c4e6736308aed8f
