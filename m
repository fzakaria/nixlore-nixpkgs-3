From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Lesspass: fix src
Date: Thu, 12 Sep 2019 03:16:21 +0000
Message-ID: <68533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68533
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

An incorrect build script was accidentally merged for lesspass-cli:
At the reviewer's request I renamed the package from lesspass to lesspass-cli, but the src was dependent on the pname. When testing it locally, since the hash was unchanged, it built perfectly well, and nothing automated caught it for whatever reason.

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

cc @ myself

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68533
base-commit: 2e47cb88ea081af47df986f17df341ac0265a8a4
