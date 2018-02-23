From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] racket: on darwin, use libiconv
Date: Fri, 23 Feb 2018 23:51:14 +0000
Message-ID: <35429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35429
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without libiconv, racket doesn't support UTF-16, and this breaks one
of the tests.

Closes #34576

###### Motivation for this change

Make racket build on Darwin.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [] NixOS
   - [✓] macOS
   - [✓] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [✓] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [✓] Tested execution of all binary files (usually in `./result/bin/`)
- [✓] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The binaries that require `libX11.6.dylib` in the library path for dynamic loading don't run, but I think that's in scope for another commit.

On Linux side this commit introduces zero change to derivations.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35429
base-commit: db0abe98bfa7adad39912edad44743de030f8300
