From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-bash-completions: 0.2 -> 0.4
Date: Mon, 13 Nov 2017 10:21:05 +0000
Message-ID: <31598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31598
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bunch of fixes, and now completes attribute paths when `<nixpkgs>`
syntax as file input is used.

Hopefully shouldn't be that many bugs left now :)

###### Motivation for this change

[0.4](https://github.com/hedning/nix-bash-completions/releases/tag/v0.4):
- Fix `nix-build -A nixUn` completion.
- Fix `nix-build some/path -A`, the script didn't take realpath of `some/path`

[0.3](https://github.com/hedning/nix-bash-completions/releases/tag/v0.3):
- All commands should now complete attribute paths when supplying `'<nixpkgs>` as file input
- nix-env: `-A` only worked for `-i`/`--install`, now works for all main operations
- nix-env will now only complete main operations until one has been supplied
- nix-env --switch-generation will now complete generations
- nix-channel: completes channel names properly now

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
GitHub: https://github.com/NixOS/nixpkgs/pull/31598
base-commit: 38737386d5f6ac8bb5fa999712905058292ea5f7
