From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lesspipe: init at Debian version
Date: Mon, 09 May 2016 21:49:58 +0000
Message-ID: <15337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15337
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I just switched to NixOS and missed this convenience script from Debian. Most distributions seem to have something similar to this. Here I copied the script and manual verbatim from the Debian stable `less` package (it is not packaged separately), which can be found here: https://packages.debian.org/jessie/less

This is my first Nix espression (so please educate me).
- I patched this in-place (after copying from Debian) to use `mktemp` instead of the deprecated `tempfile` and to use the `moreutils` and `which` dependencies.
- This has a lot of soft runtime dependencies, which I ignored (they are checked at runtime using `which`).
- I discovered `nix.useChroot` only after having built this version of the expression. Enabling it now doesn't trigger a rebuild with `nix-build` so I don't think I actually tested using sandboxing.
- As an alternative, I also wrote an expression for [this lesspipe.sh](https://github.com/wofr06/lesspipe), which seems similar but unrelated (but is packaged separately). I'm not sure which one is more appropriate for nixpkgs. See #15338

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15337
base-commit: b10659196b14358858c786749824956fac3a889d
