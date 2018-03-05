From: "chrisburr" <chrisburr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libpqxx: Add dependency on doxygen and xmlto
Date: Mon, 05 Mar 2018 11:01:11 +0000
Message-ID: <36334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36334
X-GitHub-Login: chrisburr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Unable to build hydra due to this error when building `libpqxx`:
```
if test -x "/cvmfs/lhcbdev.cern.ch/nix/store/mdxz9iba3irpy37jabkfx3aqra3wvpgb-doxygen-1.8.14/bin/doxygen"; then \
  /cvmfs/lhcbdev.cern.ch/nix/store/wgfllczzdy62a5q1wm1ibk2v1lvvqprw-coreutils-8.29/bin/mkdir -p html/Reference; \
  /cvmfs/lhcbdev.cern.ch/nix/store/mdxz9iba3irpy37jabkfx3aqra3wvpgb-doxygen-1.8.14/bin/doxygen Doxyfile; \
  touch reference-stamp; \
else \
  echo >&2; \
  echo >&2 "*****************************************************"; \
  echo >&2; \
  echo >&2 "Doxygen not found."; \
  echo >&2 "Install it, or configure with --disable-documentation"; \
  echo >&2; \
  echo >&2 "*****************************************************"; \
  exit 1; \
fi

*****************************************************

Doxygen not found.
Install it, or configure with --disable-documentation

*****************************************************
make[1]: *** [Makefile:484: reference-stamp] Error 1
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/36334
base-commit: 81fed4d582ad9db7091e7c602dd1a793cd907b45
