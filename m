From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] darwin.Libsystem: export i386 symbols
Date: Fri, 03 Mar 2017 05:40:30 +0000
Message-ID: <23432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23432
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current darwin.Libsystem loses i386 symbols when doing reexporting of
symbols from some of the libraries. This effectively prevents users from
compiling with -m32. This commit exports i386 symbols from
libsystem_{c,kernel}.dylib into libSystem.B.dylib.  This does not
address a single symbol from libSystem_internal.dylib.

The $out/lib/system/libsystem_{c,kernel}.dylib will still come as x86_64
only, but that doesn't seem to be important.

###### Motivation for this change

* Advance in fixing wine for Darwin (#8849)
* Might fix SML/NJ on Darwin (#16018)

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23432
base-commit: 98ef3b8a93e1f7405a4113b1eb16e86d4739c1e9
