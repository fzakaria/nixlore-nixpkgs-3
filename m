From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] objconv: 2.16 -> 2.44
Date: Sun, 12 Mar 2017 21:53:50 +0000
Message-ID: <23817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23817
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

objconv.zip at the [upstream](http://www.agner.org/optimize/) is not versioned, i.e. it changes after each release, and I have not found any third party versioned or actual mirrors, so I created a new one at archive.org ([details](https://archive.org/details/objconv/), [files](https://archive.org/download/objconv/)) and directed `fetchurl` at it.

Added `objconv.doc` output (not installed by default) with PDF documentation.

###### Things done

- [x] Tested using sandboxing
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
GitHub: https://github.com/NixOS/nixpkgs/pull/23817
base-commit: 1dad430b91ea9b311cedf0b23d8bb439db273427
