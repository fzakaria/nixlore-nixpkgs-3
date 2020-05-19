From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rhine, rhine-gloss: Remove broken marker
Date: Tue, 19 May 2020 17:43:16 +0000
Message-ID: <88180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88180
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I cloned fresh from `master` and tested like this:
```
$ echo "{ allowBroken = true; }" > ~/.config/nixpkgs/config.nix

$ nix repl .
Welcome to Nix version 2.3.4. Type :? for help.

Loading '.'...
Added 11883 variables.

nix-repl> :b haskellPackages.rhine
[2 built, 43 copied (132.5 MiB), 10.6 MiB DL]

this derivation produced the following outputs:
  doc -> /nix/store/2x5g9gk7396nz20fcglrca0cxrav5w97-rhine-0.6.0-doc
  out -> /nix/store/nq99lc10zm9wg0g50pmbhjzmikan66bn-rhine-0.6.0

nix-repl> :b haskellPackages.rhine-gloss
[2 built, 47 copied (1010.7 MiB), 142.0 MiB DL]

this derivation produced the following outputs:
  doc -> /nix/store/062pizv6mczkqb25fbcwgdf8a13h3flv-rhine-gloss-0.6.0.1-doc
  out -> /nix/store/aw6lcfcx06apx2jxq30ibs9vcgpaqqa1-rhine-gloss-0.6.0.1
``

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88180
base-commit: e1524e005b90d0bcf4de372aa1c583d19b99109c
