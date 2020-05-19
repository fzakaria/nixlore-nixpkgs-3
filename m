From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] handbrake: allow building from checkout
Date: Tue, 19 May 2020 04:31:30 +0000
Message-ID: <88127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88127
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Further to #86857, there is a bit of an anti-pattern with how the source is handled, that I would like to rectify:

1. Use fetchFromGitHub and construct version.txt so we can point $src at something else (a fork, a local checkout, etc) and still be able to build it.
2. Build in parallel to speed things up.
3. Do the patching in postPatch where it belongs as opposed to preConfigure
4. Build with additional hardening in case we try to process a wonky file

Cc: @Anton-Latukha @doronbehar

We really only need DATE and HASH in version.txt for things to work -
the rest are just to be make the "About" window look nicer.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88127
base-commit: 6d14bfa4aca15795f71d66f1b52ebf578be9904a
