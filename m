From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] i3blocks: search for config in correct system directory
Date: Thu, 12 Jan 2017 20:47:20 +0000
Message-ID: <21839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21839
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `SYSCONFDIR` variable used in the Makefile servers two purposes:

1) During buildPhase, it is hardcoded into the executable as one of
   the locations that will be searched for the `i3blocks.conf` config
   file. We want this set to `/etc`, so that `/etc/i3blocks.conf`
   will be automatically loaded if it exists, as specified in the
   manpage.

2) During installPhase, it specifies the location that the sample
   `i3blocks.conf` should be installed to. We want this to be `$out/etc`.

Case 2 was already handled correctly, but case 1 was not. This resulted
in i3blocks instead searching for `i3blocks.conf` in the default value of
`SYSCONFDIR`, which is `/usr/local/etc`, a directory which generally does
not exist on NixOS. This commit remedies this problem by setting
`SYSCONFDIR=/etc` during buildPhase.

A minor stylistic fix (correcting a usage of `makeFlags` to `buildFlags`) has also been applied in this commit.

###### Motivation for this change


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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21839
base-commit: 05bb3fe22e2cfa47a77fa44e278b78e6f21e988f
