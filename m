From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Thu, 20 Jun 2019 19:50:37 +0000
Message-ID: <63589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds a module for mautrix-telegram.
The module has been tested and is confirmed to work.

A patch has been submitted and merged upstream (https://github.com/tulir/mautrix-telegram/pull/332) to allow API tokens to be supplied securely through environment variables instead of being written to the world-readable nix store.

The module is based on https://github.com/NixOS/nixpkgs/pull/60151.

###### Blockers

- [x] ~~Safe Telegram API token handling: https://github.com/NixOS/nixpkgs/pull/63947~~
- [x] ~~Removal of app service registration (to protect the AS' token)~~
- [ ] ~~Serialisation of the config attribute set which contains `mkOverride` values (https://github.com/NixOS/nixpkgs/pull/63589#discussion_r299780638)~~ _Will be solved later by migrating to the types and writers defined in RFC42._
- [x] ~~Rename `services.mautrix-telegram.config` to `services.mautrix-telegram.settings`?~~
- [x] ~~Set `logging.loggers.aiohttp.level = "WARNING"` instead of "INFO" which leaks the AS token in the logs by default~~
- [x] ~~No config rewrite: https://github.com/tulir/mautrix-python/pull/11~~

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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

CC: @Vskilet, @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63589
base-commit: d6bbe6c0f5c27014801008280faaa0e50e00a50b
