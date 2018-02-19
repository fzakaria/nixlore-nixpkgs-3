From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llvmPackages_{4,5}: musl compat
Date: Mon, 19 Feb 2018 18:47:19 +0000
Message-ID: <35195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35195
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix llvm, clang, libcxxClang.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Setting triples is part of one approach for enabling cross-compilation,
but for now only address native compilation and avoid rebuilds.

-----

Prebuilt versions of these are available via cache.allvm.org if that's  useful, details here: https://github.com/NixOS/nixpkgs/pull/34645 ("Quickstart with Binary Cache").

On Nix 2.0 you can probably use a temporary store or something to do this quickly without trusting the ALLVM cache system-wide...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35195
base-commit: bad8b21c2824172df7d70c114d5194788c34139f
