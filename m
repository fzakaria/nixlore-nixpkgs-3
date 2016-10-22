From: "forficate" <forficate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] weechat: Fixed Darwin build issues
Date: Sat, 22 Oct 2016 13:42:25 +0000
Message-ID: <19767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19767
X-GitHub-Login: forficate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #19684. WeeChat fails to build on Darwin due to res_9_init missing symbol.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS). 
- Built on platform(s)
  - [ ] NixOS
  - [X] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Build was failing with res_9_init missing on OS X. Resolved with a little help from
https://github.com/Homebrew/homebrew-core/pull/4427.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19767
base-commit: 35bcfdbbfb06b50124afdd714426faced16a097e
