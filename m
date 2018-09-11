From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] aws-vault: 4.1.0 -> 4.3.0, pass linker flag for specifying app version
Date: Tue, 11 Sep 2018 01:04:06 +0000
Message-ID: <46503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46503
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Among other things, brings in fixes for compilation issues:

- [v4.3.0](https://github.com/99designs/aws-vault/releases/tag/v4.3.0)
   > Update go-keychain to resolve Go 1.11 compilation issue
- [v4.2.1](https://github.com/99designs/aws-vault/releases/tag/v4.2.1)
   > compatibility with go 1.10
- [v4.2.0](https://github.com/99designs/aws-vault/releases/tag/v4.2.0)

The linker flag makes it so that you get back the correct version string when you specify `--version`:
```sh
$ aws-vault --version
v4.3.0
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46503
base-commit: e8e4e9c2481f79c059d4f8400c5e707f636b5320
