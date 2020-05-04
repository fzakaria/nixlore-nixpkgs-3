From: "rby" <rby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] quicklisp-to-nix: fix missing '&&' after test command
Date: Mon, 04 May 2020 20:26:52 +0000
Message-ID: <86837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86837
X-GitHub-Login: rby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes an issue running `quicklisp-lisp-launcher.sh` when exporting LD_LIBARY_PATH
```
/nix/store/jfw010jvn44q0612x7yd3p6km9p7hydy-lisp-quicklisp-2017-03-06/bin/quicklisp-lisp-launcher.sh: line 3: test: too many arguments
```
###### Things done

- [ x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86837
base-commit: 2e3ae5411705d2aad07a818fa73682b3fa6cd5fc
