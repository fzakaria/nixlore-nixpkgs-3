From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [WIP] zkg: init at 2.0.7
Date: Fri, 27 Dec 2019 22:01:00 +0000
Message-ID: <76589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76589
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In order to get a more idiomatic integration of the Zeek network monitor the accompanying package manager should be available.

###### Things done
This PR only concerns itself with making zkg itself available. The packages and wrapping can be added later (maybe even in a separate flake).

###### Remaining Problems
- [ ] The `ZEEK_DIST` variable needs to point to a source tree of zeek instead of the build output.
- [ ] The configuration in `$HOME/.zkg/config` has to be edit manually to point plugin and script dirs to a writable location.

###### Default Checkboxes

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @marsam, you might be interested?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76589
base-commit: 435b8862c66833f0437ff14465489edc4c2152ee
