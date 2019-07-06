From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] betterlockscreen: add missing runtime dependencies
Date: Sat, 06 Jul 2019 10:17:32 +0000
Message-ID: <64376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64376
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The motivation for this change is to add missing runtime dependencies on:

 1. procps (pidof)
 2. xrdb

These dependencies may not be missing when using betterlockscreen from an environment such as the "system path", but they can be witnessed as missing from within a pure nix-shell, for example.

## Example 1
```
[nix-shell:~]$ betterlockscreen -u /home/emmanuel/Media/Images/backgrounds/current.jpg
Got 1366x768 /home/emmanuel/.cache/i3lock/1366x768
/nix/store/kv7qjbzpn8nsa0rhyw1czy4wjdic88d1-betterlockscreen-3.0.1/bin/.betterlockscreen-wrapped: line 141: xrdb: command not found
/nix/store/kv7qjbzpn8nsa0rhyw1czy4wjdic88d1-betterlockscreen-3.0.1/bin/.betterlockscreen-wrapped: line 141: xrdb: command not found
/nix/store/kv7qjbzpn8nsa0rhyw1czy4wjdic88d1-betterlockscreen-3.0.1/bin/.betterlockscreen-wrapped: line 141: xrdb: command not found
/nix/store/kv7qjbzpn8nsa0rhyw1czy4wjdic88d1-betterlockscreen-3.0.1/bin/.betterlockscreen-wrapped: line 141: xrdb: command not found
```
## Example 2
```
[nix-shell:~]$ betterlockscreen -l dimblur
Got 1366x768 /home/emmanuel/.cache/i3lock/1366x768
/nix/store/kv7qjbzpn8nsa0rhyw1czy4wjdic88d1-betterlockscreen-3.0.1/bin/.betterlockscreen-wrapped: line 70: pidof: command not found
/nix/store/kv7qjbzpn8nsa0rhyw1czy4wjdic88d1-betterlockscreen-3.0.1/bin/.betterlockscreen-wrapped: line 95: pidof: command not found
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] ~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after) - before:  148788144 after: 155766472
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64376
base-commit: 336bfbd40d6cac56c248fecd8b2bf0014f1d48ac
