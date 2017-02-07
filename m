From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spideroak: enable it to appear in the application menus
Date: Tue, 07 Feb 2017 18:26:28 +0000
Message-ID: <22529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22529
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Put files in `$out/share` instead of `$out/usr/share`

###### Motivation for this change

On Gnome, at least, SpiderOakONE doesn't appear in the application menus and this also stops it from being used with the standard autostart mechanism in `~/.config/autostart`.

The main reason it doesn't appear is that the relevant files are in `$out/usr` instead of `$out`. However, the name of the executable is changed when the derivation creates a wrapper, so the `.desktop` file has to be changed to match.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22529
base-commit: bfd7fe8ba5b1b3ae5015f23bcb3ccd64bb708836
