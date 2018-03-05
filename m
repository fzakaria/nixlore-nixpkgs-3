From: "DougBurke" <DougBurke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cfitsio: 3.41 -> 3.43
Date: Mon, 05 Mar 2018 00:00:58 +0000
Message-ID: <36316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36316
X-GitHub-Login: DougBurke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Version update.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

###### Additional notes

I tried `nix-shell -p nox --run "nox-review wip"` but it failed building `dcraw` with what looked to me a completely-unrelated issue: there were a lot of warnings from `gcc-7.3.0` about misleading indentation and other recently-added warnings, with the error apparently being (there was a long trace-back and I didn't investigate thoroughly):
```
dcraw.cc:9245:25: error: call of overloaded 'abs(unsigned int&)' is ambiguous
       if (abs(i) < abs(c)) {
```
The `cfitsio` library now has (as of version 3.42) support for using the `curl` library to support file access via the `https` protocol. I did try adding a flag to build this, but it wasn't clear to me if I had truly succeeded due to what appears to be https://github.com/NixOS/nix/issues/598 - namely I couldn't flip the flag from its default value (I am a nix neophyte).

The `cfitsio` library also has optional support for bzip-encoded files, which suffered a similar fate.

The `cfitsio` library has a simple test-suite - build a program against the library, run it and it produces screen output, and then compare this output to the expected value. Is it worth adding a test suite for this?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36316
base-commit: f03c5eb88a4f180b05d34ba18a3b2d58e71c7383
