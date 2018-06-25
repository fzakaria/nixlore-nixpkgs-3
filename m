From: "imalsogreg" <imalsogreg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pHash: init at 0.9.4
Date: Mon, 25 Jun 2018 01:01:14 +0000
Message-ID: <42546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42546
X-GitHub-Login: imalsogreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`pHash` is a useful c library with several small quirks in its build process and increasing numbers of workarounds for building on other systems.

We also have `phash` Haskell bindings in `nixpkgs` which is broken due to lack of packaging of the c library.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on 14.3.4. Tested compilation of all pkgs that depend on this change using nox-review
NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`) (N/A)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

###### Additional testing

**C**
Wrote a small c program depending on `pHash` which passes a CLI argument to the library and prints the hash. This works on NixOS and Darwin. 

**Haskell**
The `phash` Haskell library with modifications to the cabal file, to use `pkgconfig-depends` field. This doesn't quite work out of the box, for reasons I am still trying to understand (and which may be due to problems with `pHash`, my nix packaging, `cabal`, or `pkg-config`, or any combination of the above). I can get the library to compile only if I add a second fake `pkg-config` dependency (I chose `libzmq` randomly). With two entries in `pkgconfig-depends` field, the `phash` bindings can successfully hash an image from a filepath. However when using only the true dependency, `configure` phase fails:

```
Setup: Missing dependency on a foreign library:
* Missing C library: pHash
This problem can usually be solved by installing the system package that
provides this library (you may need the "-dev" version). If the library is
already installed but in a non-standard location then you can use the flags
--extra-include-dirs= and --extra-lib-dirs= to specify where it is.
builder for '/nix/store/larbzl42wciih3ac4ffd1cd02blpw2gc-phash-0.0.6.drv' failed with exit code 1
error: build of '/nix/store/larbzl42wciih3ac4ffd1cd02blpw2gc-phash-0.0.6.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42546
base-commit: 66350c0e18b0865020a6994ca66687990b134264
