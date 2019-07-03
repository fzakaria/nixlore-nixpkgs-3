From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] redeclipse: fix license info
Date: Wed, 03 Jul 2019 03:41:37 +0000
Message-ID: <64228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64228
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Got tired of seeing output similar to this:
```
$ nix-env -f /home/jon/.cache/nix-review/pr-64225/nixpkgs -qaP --xml --out-path --show-trace --meta
derivation 'redeclipse-1.6.0' has invalid meta attribute 'license'
```
the zlib listed in the license array is getting inherited from the parent scope (the zlib derviation) rather than the license. Looked up zlib license through license attr set to make it unambiguous.

Also quoted url while i was at it.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

$ nix path-info -Sh ./result
/nix/store/8grwyzf9fxar54a12rdxzrr9fsnjfazz-redeclipse-1.6.0       1.2G

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64228
base-commit: bb34d29daa584f67e36813e45ebf1455b8e652b7
