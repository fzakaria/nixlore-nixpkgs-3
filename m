From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libpsl: 0.20.2 -> 0.21.0 / publicsuffix-list: init at 2019-05-24
Date: Sat, 25 May 2019 22:26:02 +0000
Message-ID: <62070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62070
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- `publicsuffix-list` is now its own data derivation so it can be reused by other ; and it allows semi-automatic update of this dataset (right now we're shipping an outdated list)
- `libpsl` update taking the system-wide PSL as input
- switched from `icu` to `libidn2`+`libunistring` in libpsl because it is upstream default and it reduces overall closure size
- added myslef as maintainer of both derivations

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```ini
$ /nix/store/57dvdfm90pkckfm7y47kljxsl7szh4rw-libpsl-0.21.0/bin/psl --version
psl 0.21.0 (0x001500)
libpsl 0.21.0 (+libidn2/2.1.1)

Copyright (C) 2014-2018 Tim Ruehsen
License: MIT

$ /nix/store/57dvdfm90pkckfm7y47kljxsl7szh4rw-libpsl-0.21.0/bin/psl --print-info
dist filename: /nix/store/szphjhh0j68yhddyw2zh8ykr00mhd1r2-publicsuffix-list-2019-05-24/share/publicsuffix/public_suffix_list.dat
builtin suffixes: 8753
builtin exceptions: 8
builtin wildcards: 64
builtin filename: /nix/store/szphjhh0j68yhddyw2zh8ykr00mhd1r2-publicsuffix-list-2019-05-24/share/publicsuffix/public_suffix_list.dat
builtin file time: 1 (jeu., 01 janv. 1970 01:00:01 CET)
builtin SHA1 file hash: 82a6723fa5ebb37bbbd0a32f6e2f614be275c932
builtin outdated: 0
```
```ìni
$ nix path-info -sSh /nix/store/k746lpxpvm9h9bjy793k985i6manryr5-libpsl-0.20.2-list-2017-02-03
/nix/store/k746lpxpvm9h9bjy793k985i6manryr5-libpsl-0.20.2-list-2017-02-03        115.8K   64.2M

$ nix path-info -sSh /nix/store/57dvdfm90pkckfm7y47kljxsl7szh4rw-libpsl-0.21.0
/nix/store/57dvdfm90pkckfm7y47kljxsl7szh4rw-libpsl-0.21.0        116.8K   28.9M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62070
base-commit: fcd012eed69bb05c387011b91ee6631354d0b59e
