From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "ipfs: 0.4.6 -> 0.4.8"
Date: Sun, 23 Apr 2017 13:51:58 +0000
Message-ID: <25149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25149
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a3098900448544a084cb0ab0d83d9caadd19bbca.

###### Motivation for this change

Solves #24704 

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I tested to upgrade ipfs to 0.4.7 but it resulted in the same error as reported by #24704 - so I simply rolled back the update.

I think it is more important to have a IPFS running than running none because the update failed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25149
base-commit: a02b18998fabaa43e31aa133ce83b4d5558c7f59
