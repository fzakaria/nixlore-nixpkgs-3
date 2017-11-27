From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Sync all-cabal-hashes with a38a3e2
Date: Mon, 27 Nov 2017 05:40:31 +0000
Message-ID: <32096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32096
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bring `all-cabal-hashes` in line with a38a3e21291ca8e751959a3f797ed2729bed6029 to facilitate easier and more frequent updates. I ran
```bash
git cherry-pick -x --strategy-option=theirs --no-merges --first-parent `git log --reverse --format=format:%H ..origin/master -- pkgs/data/misc/hackage/default.nix`
```
to cherry-pick these commits.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/32096
base-commit: 0990eea5673fd357b6efbdce183f5e356c1bc37c
