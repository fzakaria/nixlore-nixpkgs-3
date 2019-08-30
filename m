From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] thunderbird, thunderbird-bin: 60.8.0 -> 68.0
Date: Fri, 30 Aug 2019 10:29:57 +0000
Message-ID: <67754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67754
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Many updates and fixes.

https://www.thunderbird.net/en-US/thunderbird/68.0/releasenotes/

Unsolved problem: when you upgrade from older version, the old profile is ignored and a new profile is created.
Workaround: launch Thunderbird with `-P` option and select the old profile. This is only needed for the first time.
https://bugzilla.mozilla.org/show_bug.cgi?id=1542025

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @nbp @edolstra @Fuuzetsu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67754
base-commit: 81760f32353fa7f309a49fda17d90f43ac1e9a42
