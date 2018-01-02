From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc: bootstrap 8.2.2 with 8.2.1-binary.
Date: Tue, 02 Jan 2018 20:20:48 +0000
Message-ID: <33350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33350
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

8.2.1-binary will be necessary to bootstrap `aarch64-linux` as 7.10.3-binary is not supported on that platform.

###### Things done

I have tested this on `x86_64-linux` by bootstrapping GHC and building a subset of `haskellPackages`. `armv7l-linux` and `aarch64-linux` still cannot bootstrap GHC due to unrelated issues, but as this is a prerequisite and it will cause a rebuild of `haskellPackages`, it might be a good idea to check it in before the other changes needed to get those platforms working, especially considering it's a straightforward change that shouldn't need any real review.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33350
base-commit: f1a6fa6eec0541d4fbc3b61aedd97c6027922976
