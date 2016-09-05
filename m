From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs24Macport: fix SDK version issue
Date: Mon, 05 Sep 2016 00:52:40 +0000
Message-ID: <18307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18307
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`emacs24Macport` stopped building, and with it dependencies like `mu`.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

While this fix got me unstuck and is fairly important, imo, because emacs, it seems like something is wrong in the darwin stdenv since `AvailabilityMacros.h` should be setting this for us. Somehow a mix of versions is confounding detection mechanisms in the build system for this and probably other packages. (cc @copumpkin)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18307
base-commit: 845cb949fca5fdfc56749e092a67c22f0e4515f7
