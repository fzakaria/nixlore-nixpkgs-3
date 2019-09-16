From: "Kha" <Kha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ccacheWrapper: make usable with clang
Date: Mon, 16 Sep 2019 13:05:42 +0000
Message-ID: <68896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68896
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix `ccacheWrapper` support for clang by preserving original `wrapCCWith` arguments.
Before:
```
$ nix-build -E 'with import <unstable> {}; hello.override { stdenv = overrideCC stdenv (ccacheWrapper.override { unwrappedCC = clang.cc; }); }'
[...]
checking for gcc... clang
checking whether the C compiler works... no
configure: error: in `/build/hello-2.10':
configure: error: C compiler cannot create executables
```
After:
```
$ nix-build -E 'with import ./. {}; hello.override { stdenv = overrideCC stdenv (ccacheWrapper.override { cc = clang; }); }'
[...]
/nix/store/ph4myfmwyaj4k30wh21cs4j2hbmqk1fd-hello-2.10
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @FRidh?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68896
base-commit: 054f01ee1ba7ea86f8442b7dcc9d99b8aece5427
