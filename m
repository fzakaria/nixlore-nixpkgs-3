From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python: django-compat & django-hijack tests (also bump django-hijack)
Date: Sun, 28 May 2017 00:34:58 +0000
Message-ID: <26166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26166
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Ah - seems we were both tinkering with this one at the same time.

Both `django-compat` and `django-hijack`'s (same author) tests are run using a custom `runtests.py` script, which isn't included in the sdist packages on pypi. So I fixed the two packages by pulling the source from github tags instead and included a custom `checkPhase`.

While I was at it I also bumped `django-hijack` to the latest version and split it into a separate file.

I'm not totally sure as to the origin of `django-hijack`'s django 1.9 requirement, but, well, the tests sure as hell pass with django 1.11.1. So I'm assuming it's safe to disregard that problem as ancient history...? 

Added self as maintainer as I think I (or one of my old colleagues) added these packages in the first place.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26166
base-commit: d0f2361bc1ffdff631fc7ebb9c2ec1b08b135898
