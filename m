From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pgpool: 3.4.14 -> 4.0.5
Date: Tue, 06 Aug 2019 19:04:15 +0000
Message-ID: <66224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66224
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I needed to use latest version of pgpool (4.0.5) and wanted to contribute my change back.
This change also patches the code to allow providing an absolute path for pool_passwd. Originally pgpool is looking for the pool_passwd in the same directory where configuration is located. Having it accept an absolute path gives more flexibility.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS (pgbouncer doesn't compile on OS X without an extra effort so I didn't bother)
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) (no tests that I'm aware of)
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after) (was getting an error about stdenv: `error: cannot auto-call a function that has an argument without a default value ('stdenv')`)
- [ ] Ensured that relevant documentation is up to date (this is just a package and I don't believe there's a documentation beyond the meta data)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @ (no idea who is a maintainer for it)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66224
base-commit: ee4b93eab4fe7e97340810eb1b275a26117c8d05
