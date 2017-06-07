From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-artwork: add more wallpapers
Date: Wed, 07 Jun 2017 21:13:54 +0000
Message-ID: <26460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26460
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[nixos-artwork](https://github.com/NixOS/nixos-artwork) has some NixOS artwork. The package `nixos-artwork` includes only the `Gnome_Dark` wallpaper.

This PR restructures the `nixos-artwork` package to make it easy to selectively incorporate other components from upstream without needing to download the full package.

Until now only the Gnome_Dark wallpaper was included. Add other wallpapers available in the package repository.

This has been previously discussed in https://github.com/NixOS/nixpkgs/commit/48381b7621a51512fa0a87f019d5d5915d9f3d20 and https://github.com/NixOS/nixpkgs/commit/248a1b4d51555ce1ca5c3d8d496ec4ee9ef07f54.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26460
base-commit: f11d5c16307bf18a3ddfe03bd4874654187700fa
