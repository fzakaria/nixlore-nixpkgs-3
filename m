From: "mikemckibben" <mikemckibben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oracle-instantclient: fixes dylib rpath on macos
Date: Thu, 16 Aug 2018 21:27:05 +0000
Message-ID: <45157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45157
X-GitHub-Login: mikemckibben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Libraries and applications linked against the oracle-instantclient package on MacOS fail with the following error due to rpath not being patched:
```
dyld: Library not loaded: @rpath/libclntsh.dylib.12.1
  Referenced from: /nix/store/zhrzcdamy5vppxyg5h7w8pbiizqkbmxg-ocilib/lib/libocilib.4.dylib
  Reason: image not found
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ x ] NixOS
   - [ x ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ x ] Tested execution of all binary files (usually in `./result/bin/`)
- [ x ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ x ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@pesterhazy @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45157
base-commit: 6bc625ada9a0879b417e6ecaa48254511861f868
