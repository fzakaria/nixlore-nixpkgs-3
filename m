From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.libnacl: init at 1.5.0
Date: Sat, 18 Mar 2017 19:49:49 +0000
Message-ID: <24020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24020
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To add libnacl to pythonPackages.
This is needed to upgrade tribler to 7.0.0-beta (still working on it) and might be useful for other packages.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
It might need another substitution in postPatch to work in macOS, i have no way to test it, but the current substitution affects linux only.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24020
base-commit: 13447dde558dcf3ec5b2f131cab7228741672a93
