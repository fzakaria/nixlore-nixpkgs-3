From: "lucafavatella" <lucafavatella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] androidenv: update generated expressions
Date: Mon, 09 Mar 2020 03:52:00 +0000
Message-ID: <82118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82118
X-GitHub-Login: lucafavatella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on #82067 .

###### Motivation for this change

Refresh the generated expressions.

This started by reusing bits from #58131 , grew with some smoke testing of emulator and adb, and reusing some bits from #78623 .

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
  - I am afraid I do not have time for understanding and testing this - help welcome.
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
     - As mentioned in commit "bump emulator version to latest stable - as per Linux", "Each OS has a distinct version..." so on macOS it may be not possible to use an emulator: I am not sure whether emulator version is configurable with the current version of the scripts. Help is welcome.
   - [x] other Linux distributions
     - Ubuntu Bionic on Travis CI.
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - I am afraid I do not have time for understanding and testing this - help welcome.
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  - I am afraid I do not have time for understanding and testing this - help welcome.
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
  - I tested some binaries, not all. Please refer to comments for details.
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - I am afraid I do not have time for understanding and testing this - help welcome.
- [ ] Ensured that relevant documentation is up to date
  - I did one update but I am afraid for bringing all of the documentation to tested working examples would take too much time and I am unable to do that. (I am not sure whether the documentation examples are also present somewhere as tests executed on some CI server - that would make the doc simpler to update.)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82118
base-commit: e2920d957ac60f4cab3f3f21cc7281209b2fe535
