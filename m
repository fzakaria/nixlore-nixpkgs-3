From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gwrap: remove unnecessary checks
Date: Wed, 21 Dec 2016 22:20:11 +0000
Message-ID: <21344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21344
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Within gwrap, an OS check is performed to see if the system is using FreeBSD to include a package. However, the gwrap package is set to only build for Linux. Even if the package is set to build for Linux and FreeBSD, a dependency (guile_lib) only builds on GNU platforms, which is currently set to only Linux.

We should remove this unnecessary check, or we should get this package and all dependencies to build (if able) on Linux and FreeBSD.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21344
base-commit: a216fc4ca9fbaf313f1f9d433fd4b219cfeba98f
