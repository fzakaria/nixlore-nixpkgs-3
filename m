From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] [20.03] update firefox to latests stable (secure) release
Date: Sat, 04 Apr 2020 11:41:36 +0000
Message-ID: <84248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84248
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Now that we are approaching the 20.03 release it is probably time to either update the Firefox expression (this PR) or mark it as insecure. (https://www.mozilla.org/en-US/security/advisories/mfsa2020-11/)

With 19.09 I started taking an alterantve approach at keeping stable firefox builds available on the stable branch. The challenge here is to keep the dependencies updated. Back in the days (before it required rustc) we occasionally just bumped the dependencies in the stable branch (through a staging cycle). That has show to be rather high impact. Especially the python packages do not seem to like that. (Random OpenSSL, sqlite, … issues)

For 20.03 I volunteer to do the same as for 19.09 and just maintain a bunch of additional attributes for all the dependencies that are required for Firefox. It is mostly tedious (time consuming) work but that has shown to be worth it. If we intend to change that we should put that in writing and have a clearly defined strategy for newer releases.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @NixOS/nixos-release-managers
cc @samueldr can you try this build on a real aarch64 device? I still haven't gotten any of those that I ordered -.-

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84248
base-commit: 8532dd179ceb2affc1606a8a05ba501cbd1198ad
