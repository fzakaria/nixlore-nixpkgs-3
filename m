From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP zathura: Enable synctex support
Date: Sat, 04 Jun 2016 21:23:45 +0000
Message-ID: <15984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15984
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Zathura has synctex support. It's enabled by passing `WITH_SYNCTEX=1` to the make.

I would like to prepare the patch myself but has an issue. After adding `WITH_SYNCTEX=1` to the `makeFlags` I get next error:

```
zathura/synctex.c:8:36: fatal error: synctex/synctex_parser.h: No such file or directory
```

I looked through Gentoo's ebuild for zathura and found it adds `app-text/texlive-core` to dependencies.

Adding `texlive.synctex` to the `buildInputs` doesn't help.

/cc @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15984
base-commit: 4fbafb23957c04dded895a17f052428fa21e51e9
