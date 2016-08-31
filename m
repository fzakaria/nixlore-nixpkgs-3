From: "reltuk" <reltuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openjdk: Keep {include,man} in $out/lib/opendjk.
Date: Wed, 31 Aug 2016 03:14:16 +0000
Message-ID: <18140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18140
X-GitHub-Login: reltuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some JDK consumers expect the `include` directory, in particular, to be in `JAVA_HOME`. [bazel](https://github.com/bazelbuild/bazel) is one such example. It seems to do no harm to stick with the standard here, and just symlink the `{include,man}` directories into their current top-level locations as well.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is a standard layout that some JDK consumers expect.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18140
base-commit: 5f6d842ab13290b4c2b8a1fb1bf433b32409d161
