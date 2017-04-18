From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Introducing mkRustCrate
Date: Tue, 18 Apr 2017 09:45:09 +0000
Message-ID: <24991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24991
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
mkRustCrate is an alternative to Cargo for building Rust crates. It is especially useful when using NixOps, as an increasing number of web services (proxies, HTTP(S) servers, SSH servers…) are using Rust, and NixOps recompiles the world on each deployment.

My own current usage of this is with a companion tool called generate-nix-expr, which generates a Nix expression calling out mkRustCrate to keep build products between builds.

This does not replace the version and features resolution algorithm in Cargo, and hence does not yet allow build products to be cached in channels, but that is clearly a foreseeable future of this project.

The maturity level is alpha. I use it successfully to compile and deploy nest.pijul.com, which depends on more than 120 crates, including some that are non-trivial to compile, such as \*ring\*.
###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24991
base-commit: 28cc2642f09419b0a8345d6349329b851d11ad98
