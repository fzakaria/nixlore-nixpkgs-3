From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] DarwinTools: init at 1
Date: Sat, 14 Jan 2017 23:42:16 +0000
Message-ID: <21898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21898
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This derivation provides binaries for sw_vers and startupfiletool. This is useful because some configure scripts expect sw_vers to be in $PATH to determine the OS X version. DarwinTools should be usable as a native build input in these cases.

see https://github.com/NixOS/nixpkgs/search?q=sw_vers

NOTE: while this should go in apple-source-releases, it doesn't look like this is listed for any specific macOS or Developer Tools release, so I can't use the usual "applePackage" functions.
###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21898
base-commit: 2ab883c9da231619f33da82f909576ae049a8223
