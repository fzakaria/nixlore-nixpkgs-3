From: "sorbits" <sorbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_Install_git=E2=80=99s_bash_completion_so_that_it_is?= =?utf-8?q?_loaded_on_demand?=
Date: Mon, 09 Sep 2019 17:24:47 +0000
Message-ID: <68366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68366
X-GitHub-Login: sorbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Putting the bash completion file in `$out/share/bash-completion/completions` means that it will be loaded on demand by [bash-completion](https://github.com/scop/bash-completion) and is also consistent with most other packages.

With the old location, the user would either have to explicitly source the file during bash startup, or set `BASH_COMPLETION_COMPAT_DIR` before sourcing `bash_completion.sh`, which will eagerly load everything in that directory.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @peti @the-kenny @wmertens @globin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68366
base-commit: 0f45a7d5e641af53f74255ebe176b8207d0ebff8
