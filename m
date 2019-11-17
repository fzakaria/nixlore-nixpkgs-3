From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Sun, 17 Nov 2019 16:06:16 +0000
Message-ID: <73570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`bs-platform` is a [BuckleScript](https://bucklescript.github.io/) compiler with set of additional tools. It is a OCaml/ReasonML compiler with javascript backend popular for building web and mobile apps. Official distribution is done via npm which doesn't work on NixOS (fails on build of native dependencies). This is an attempt to improve [current status quo around bs-platform on NixOS full of workarounds](https://discourse.nixos.org/t/bs-platform-install/1520).

There was some [previous attempt](https://github.com/NixOS/nixpkgs/pull/66914) using `node2nix` which was closed. This PR avoids usage of NPM alltogether.

In a meantime you can install bs-platform using [this repository](https://github.com/turboMaCk/bs-platform.nix)

###### Things done

bs-platform added to nixpkgs.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @volth (who is maitainer listed as maintainer of ReasonML)

###### Credits

This is based on @hiroqn's project https://github.com/hiroqn/nix-bucklescript

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73570
base-commit: ce8de3bc0593ead9189bdcd4d30a22ccd095fe70
