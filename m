From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Correct derivation of pthreads on mingw64
Date: Tue, 02 Jan 2018 22:39:54 +0000
Message-ID: <33357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33357
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The C compiler is needed -- copy and paste error from the headers
derivation?

###### Motivation for this change

Mingw64-pthreads fails to configure currently as it can not find the C compiler. This correct the defect.

###### Things done

https://hydra.nixos.org/eval/1423028

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33357
base-commit: 2b4502c78eee1426ae1762271145193f79feaeab
