From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lesspipe: init at 1.82
Date: Mon, 09 May 2016 21:54:53 +0000
Message-ID: <15338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15338
X-GitHub-Login: martijnvermaat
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
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Please see and compare with #15337. That one uses `lesspipe` from the Debian stable `less` package, this one uses [this lesspipe.sh](https://github.com/wofr06/lesspipe).
- This has a lot of soft runtime dependencies, which I ignored.
- I discovered `nix.useChroot` only after having built this version of the expression. Enabling it now doesn't trigger a rebuild with `nix-build` so I don't think I actually tested using sandboxing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15338
base-commit: 53643f532a5eeaa19ea9800683c3853b7255d862
