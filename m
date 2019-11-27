From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update eth-utils and and eth-typing
Date: Wed, 27 Nov 2019 16:16:24 +0000
Message-ID: <74342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74342
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update Python packages `eth-utils` and `eth-typing`.

Running nix review:
```
[...]$ nix-review rev -b nixos-unstable update-eth-utils-and-typing
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs nixos-unstable:refs/nix-review/0
$ git worktree add /home/jluttine/.cache/nix-review/rev-2a98a44f75d6e2fcb4298b332194fd80024eb4ea/nixpkgs e89b21504f3e61e535229afa0b121defb52d2a50
Preparing worktree (detached HEAD e89b21504f3)
Updating files: 100% (20378/20378), done.
HEAD is now at e89b21504f3 Merge pull request #73729 from marsam/update-ibm-plex
$ nix-env -f /home/jluttine/.cache/nix-review/rev-2a98a44f75d6e2fcb4298b332194fd80024eb4ea/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 2a98a44f75d6e2fcb4298b332194fd80024eb4ea
Updating e89b21504f3..2a98a44f75d
Fast-forward
 pkgs/development/python-modules/eth-typing/default.nix | 4 ++--
 pkgs/development/python-modules/eth-utils/default.nix  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)
$ nix-env -f /home/jluttine/.cache/nix-review/rev-2a98a44f75d6e2fcb4298b332194fd80024eb4ea/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /home/jluttine/.cache/nix-review/rev-2a98a44f75d6e2fcb4298b332194fd80024eb4ea/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
[16 built, 52 copied (69.8 MiB), 25.7 MiB DL]
16 package were built:
electron-cash electrum keepkey_agent python37Packages.eth-typing python37Packages.eth-utils python37Packages.keepkey python37Packages.rlp python37Packages.trezor trezor_agent python38Packages.eth-typing python38Packages.eth-utils python38Packages.keepkey python38Packages.keepkey_agent python38Packages.rlp python38Packages.trezor python38Packages.trezor_agent

[0.0 MiB DL]
$ nix-shell /home/jluttine/.cache/nix-review/rev-2a98a44f75d6e2fcb4298b332194fd80024eb4ea/shell.nix

[nix-shell:~/.cache/nix-review/rev-2a98a44f75d6e2fcb4298b332194fd80024eb4ea]$
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74342
base-commit: bfdd3e1fe24b4868b87da761ce96a773b18ebfd8
