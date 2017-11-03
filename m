From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Fri, 03 Nov 2017 12:32:15 +0000
Message-ID: <31182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Resolves #19047, fixes #31104. Related: #16030

Rebuilt several small derivations that use `buildFHSUserEnv`, currently in the process of rebuilding Steam runtime, will tell how it goes. All good so far.

Runs ~70ms (4 times) faster than `chroot-user.rb` on my machine. Basically the same LOC count.

/cc @abbradar @bjornfor @Mic92 @spacekitteh

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31182
base-commit: 9f4024c05d57f93324762850961865cbb231680e
