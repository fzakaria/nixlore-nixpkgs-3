From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Don't set cxx_stdlib when nativeTools on linux
Date: Sat, 09 Dec 2017 06:16:33 +0000
Message-ID: <32498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32498
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no gcc paths with nativeTools, and cc isn't set.

When attempting to use nativeTools on linux, an error is produced trying to expand `cc.gcc` to set `default_cxx_stdlib_compile`. I'm guessing this would only happen on obscure unsupported linux architectures. In this case, however, I purposefully want to use nativeTools for a special build, so I'm using:
```
import <nixpkgs> { stdenvStages = import <nixpkgs/pkgs/stdenv/native> };
```
which produces:
```
value is null while a set was expected, at .../nixpkgs/pkgs/build-support/cc-wrapper/default.nix:50:27
```
If there is a better way to make this work (creating a native tools-based stdenv on linux), that's fine, too.
I realize there are reasons against and risks in doing this, but it is not meant to build a full system.

I don't believe this will break any normal use case, but I'm not entirely sure.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32498
base-commit: 14ea28807da854446ca1b9433b20b2c48f715eba
