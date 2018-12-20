From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-secret: Add gawk to wrapper
Date: Thu, 20 Dec 2018 10:23:29 +0000
Message-ID: <52562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52562
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `git-secret` script(s) use `gawk`. Before this change:
```
$ nix-env -f ~/code/nixpkgs -iA git-secret # master branch of nixpkgs
installing 'git-secret-0.2.4'
$ git secret init
/nix/store/i5xpjcrjvsh89ckkw470c94561nzw948-git-secret-0.2.4/bin/.git-secret-wrapped: line 129: gawk: command not found
'/home/aiken/code/git-secret-test/.gitsecret/' created.
/nix/store/i5xpjcrjvsh89ckkw470c94561nzw948-git-secret-0.2.4/bin/.git-secret-wrapped: line 254: gawk: command not found
```
@lo1tuma

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52562
base-commit: 84fb36b4693ff017cd446bd294296c2e7ae69164
