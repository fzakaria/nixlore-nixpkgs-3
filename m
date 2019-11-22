From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python27Packages.cherrypy: deprecating python 2.7
Date: Fri, 22 Nov 2019 16:55:36 +0000
Message-ID: <73927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73927
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A lot of packages have moved on and don't immedaitely support python
2.7 anymore. While it would be possible to patch things up in multiple
corners, python 2.7 is EOL 2020-01-01 so it doesn't seem to be worth it
anymore.

Supersedes: https://github.com/NixOS/nixpkgs/pull/73922
Related: https://github.com/NixOS/nixpkgs/pull/73920

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

There is no maintainer set for cherrypy, so not sure whom to ping except for the usual suspects
cc @FRidh @jonringer

From commit log: @dotlambda @johanot @marsam

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73927
base-commit: a71f28f000ad0d3c2ffdb50d693d3b1764d0d8a1
