From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 10 Oct 2017 15:23:30 +0000
Message-ID: <30284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Setting up Nix and Fish together can be a stumbling block for new users and an annoyance for experienced ones. It involves setting up a shell framework, installing a plugin, pointing that plugin to a POSIX shell script, deciding whether and how to suppress certain expected error messages, and figuring out how early in shell initialization this stuff needs to be sourced.

Moreover, Fish integrations (vendor-provided in some of our packages) currently only work for NixOS users. This makes them available to all Nix users, with no configuration at all.

It also locates all the logic for using `fenv` to set up the basic Nix environment in a single place, where it is usable by non-NixOS Nix users as well as NixOS users and nix-darwin users. It even places that logic in a separate file so that it can be used in combination with Fish from other sources, like Homebrew or APT, so at the very least the configuration of the essential NIX_* variables and placing the `/bin` directories of the NIX_PROFILES on the PATH happens, even for non-Nixpkgs versions of Fish.

Note that this PR also avoids reproducing #18946 on non-NixOS by preventing PATH clobbering in the same way as it is currently done on NixOS.

###### Things done
This is only partially tested! It's up for comments at the moment, not merging. Please do play with it and test it , though.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30284
base-commit: 5e7bf8c5e9da260c912e8abda5fb8a407ee3da7e
