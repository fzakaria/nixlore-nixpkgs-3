From: "j-hao" <j-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] harfbuzz-icu: symlink dylibs from harfbuzz on OSX
Date: Sat, 23 Jul 2016 06:06:04 +0000
Message-ID: <17197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17197
X-GitHub-Login: j-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When harfbuzz-icu got used, libharfbuzz-icu.dylib expects libharfbuzz.0.dylib is in the same directory. Otherwise, OSX will complain library not found
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [X] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17197
base-commit: ddb75882b6eda6f229a5b0332867af427b0a9503
