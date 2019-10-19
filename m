From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] edbrowse: Include documentation and allow for ODBC
Date: Sat, 19 Oct 2019 01:14:03 +0000
Message-ID: <71373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71373
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, reformat the expression to fit current conventions.

This could have been done while avoiding CMake if we manually walked around the directories, but running CMake ourselves fits better with Nixpkgs conventions (NixOS/nixpkgs#31236).

###### Motivation for this change

I can't remember how to use edbrowse half the time, so docs are really nice. Allowing for ODBC was a nice benefit while I was there.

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
  - before: 47_409_664
  - after (`{ odbcSupport = false; }`): 47_924_704 (+515_040)
  - after: 47_924_704 (+515_040)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @fkz @vrthra

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/71373)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71373
base-commit: 66239bcbea1a934d07161971484376e0188c23f6
