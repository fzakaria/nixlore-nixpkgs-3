From: "b123400" <b123400@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildNodePackage: Fix impure packages patching
Date: Thu, 19 Oct 2017 10:59:52 +0000
Message-ID: <30577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30577
X-GitHub-Login: b123400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`buildNodePackage` replaces impure version specs in `package.json` before `npm install`.

It currently changes package like these:
```
{
  "dependencies": {
    "package1":"latest"
  }
}
```
To:
```
{
  "dependencies": {
    "package1":"*"
  }
}
```
such that packages fetched by nix is used, pureness is maintained.

However it does not handle the case of empty version string (""), which is same as "latest".

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30577
base-commit: 6f9c76662ba8ca4ac78ef34cc2178250829a1d47
