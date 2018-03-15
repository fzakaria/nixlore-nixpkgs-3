From: "Maxdamantus" <Maxdamantus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] edbrowse: 3.6.1 -> 3.7.2
Date: Thu, 15 Mar 2018 07:52:13 +0000
Message-ID: <37077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37077
X-GitHub-Login: Maxdamantus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update edbrowse to a version that is not broken WRT its dependencies (particularly, spidermonkey).

###### Things done

edbrowse version updated, newer version using duktape instead of spidermonkey.
duktape package fixed so it additionally produces symlinks to the real shared object files (nothing in nixpkgs previously depended on it, so this probably went unnoticed).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37077
base-commit: 2e7577c99b53357ba3f0076d808e83273394b70a
