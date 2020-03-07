From: "timds" <timds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix zxcvbn-hs & zxcvbn-dvorak
Date: Sat, 07 Mar 2020 14:48:31 +0000
Message-ID: <81978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81978
X-GitHub-Login: timds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The zxcvbn-hs and zxcvbn-dvorak packages work fine, so I unmarked them as broken.
```
> nix-build --no-out-link -A haskellPackages.zxcvbn-dvorak --arg config '{ allowBroken = true; }'
/nix/store/nfkq4fdszd7xd060rkiwvkajbgdj36d9-zxcvbn-dvorak-0.1.0.0

> nix-build --no-out-link -A haskellPackages.zxcvbn-hs --arg config '{ allowBroken = true; }'
/nix/store/cwxs6z1kj48jrkn7nf4rik59vxb6wfvz-zxcvbn-hs-0.2.1.0
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81978
base-commit: 2167fc90d5ee4a8492a768b892d01992fa5a0bc1
