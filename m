From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix-zsh-completions: 0.3.3 -> 0.3.5, nix-bash-completions: 0.4 -> 0.5
Date: Tue, 21 Nov 2017 13:11:07 +0000
Message-ID: <31897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31897
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These have no dependencies and should be safe to backport to 17.09.

###### Motivation for this change

New version of nix-zsh-completions ([changelog](https://github.com/spwhitt/nix-zsh-completions/releases/tag/0.3.4)) and nix-bash-completions ([changelog](https://github.com/hedning/nix-bash-completions/releases/tag/v0.5)).

Some highlights:
- Attribute completion for cached repos specified with an url, eg. `nix-build channel:nixos-17.09 -A ...`. This is somewhat untested on 1.12 as nix on my machine refuses to download any repos due to lack of signatures.
- `--include|-I` completion for all compatible commands. (only `nix` takes the includes into account when completing attribute paths though)
- All file like completion now should work sanely in bash, ie. just like `ls` and similar commands

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31897
base-commit: 3300ec2b92530c9791a01f10261c562d1c6d3d6a
