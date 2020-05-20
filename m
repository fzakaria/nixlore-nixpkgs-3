From: "jonascarpay" <jonascarpay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ofono: fix incorrect plugin path check in patch
Date: Wed, 20 May 2020 07:02:50 +0000
Message-ID: <88254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88254
X-GitHub-Login: jonascarpay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #88178

###### Motivation for this change
From the discussion at #88178 :
The nixpkgs version of ofono is patched to read a OFONO_PLUGIN_PATH environment variable. It crashes when this variable is not set.
This also means that the services.ofono service does not work if services.ofono.plugins is empty.

The issue is that the plugin path check is inverted.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88254
base-commit: fbdbe12f50ff7c40f86e956ab813c557aac25f6f
