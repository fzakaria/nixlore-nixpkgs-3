From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] retroarch: libretro-mednafen-* -> libretro-beetle-*
Date: Sat, 25 Feb 2017 15:34:32 +0000
Message-ID: <23176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23176
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renames all mednafen-* libretro ports to beetle-* due #23163.

Alle derivation products (executables & libraries) are still called mednafen-* (that's what libretro's makefiles produce). That's why the core variables are still named that way (and why it has been named like that initially). However all package attributes & names are changed. I've added exceptions for old nix config files, I guess that this should be sufficient to inform our users about the change. Only users who aren't using the the config interface and have installed the packages explicitly won't get updates when installed by name or an error when installed by attribute. I don't believe that an alias is necessary.

@mednafen thanks for the clarification. Libretro's repos do use both names interchangeably without explaining why the alternate exists.

Closes #23163.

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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23176
base-commit: b25ef344686cfd09f573cd3a1764c9a7e7a16365
