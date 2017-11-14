From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mysql module: fix flaky check
Date: Tue, 14 Nov 2017 01:15:27 +0000
Message-ID: <31641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31641
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing packages via equality will lead to different results when package and module are from different `nixpkgs` checkouts. See https://github.com/NixOS/nixpkgs/pull/29387#issuecomment-342147663

Also, because MariaDB is actually supported, added a note to option description to make this knowledge more discover-able. In particular, https://nixos.org/nixos/options.html#mariadb currently shows zero results, but that is wrong, because `pkgs.mysql` is actually `pkgs.mariadb`.

ping @fpletz
call for test @florianjacob 

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31641
base-commit: ea2aeb7af40e5691d0408fb57f3ff59e04e41663
