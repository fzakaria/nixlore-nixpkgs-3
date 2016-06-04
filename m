From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.ShellCheck: add to all-packages.nix
Date: Sat, 04 Jun 2016 09:51:46 +0000
Message-ID: <15972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15972
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Package is suitable to being used as a tool in the global namespace.

https://www.reddit.com/r/NixOS/comments/4gqcra/how_to_find_packages_quickly_shellcheck_as_an/
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

There's some history to the packaging of shellcheck in Nix, e.g.:
- https://github.com/NixOS/nixpkgs/commit/5d294db3b2bc205f536eb2c9ac62332050297fa9
- https://github.com/NixOS/nixpkgs/commit/324719a5a611501d7b54e14f205465f5da1242b1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15972
base-commit: 7dca3873d03612f24a2650d4623fde6f35a80cfc
