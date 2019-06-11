From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plan9port: build everything on Darwin
Date: Tue, 11 Jun 2019 19:06:08 +0000
Message-ID: <62992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62992
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A commit in 2014 (see #2266) disabled building parts which depended on X11 on Mac OS.  There's no explanation given in the pull request.  In any case, many people install plan9port on Darwin specifically to use the UI components.

Aside from this, the derivation was broken on Mac OS, probably because people put the `which` and `perl` dependencies inside the !isDarwin conditional.  Some programs worked, however the static libraries did not build, so this could not be used as a buildInput to build programs
which need the libraries.  This fixes that.

###### Motivation for this change

Specifically experienced on Mac OS:

* `$out/plan9/bin/rc` was missing.
* `$out/plan9/lib/lib*.a` was missing, preventing `9l` from working.


###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS **(Same hash and path size as before)**
   - [x] macOS **(path size 111,256,024 -> 215,351,448)**
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`) **(see note)**
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date **(no docs in this repo)**
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

There's a *lot* of binaries, so I didn't run them all.  I did test the things that I needed that were missing on Mac OS (`rc` and `9l`), and they work.

`nix-review` reported that no packages were built.

This should be safe.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62992
base-commit: 0dd06ec6e70454a7397e66b490cc557a3ea5b157
