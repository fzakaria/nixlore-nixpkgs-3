From: "timclassic" <timclassic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docker: improve reproducibility of layers
Date: Sun, 16 Apr 2017 08:48:54 +0000
Message-ID: <24947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24947
X-GitHub-Login: timclassic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes file modification times to the UNIX epoch, and
ensures that files originating from the store are owned by root.  Both
changes improve reproducibility, and the latter allows proper building
on a host where the store is owned by a non-root user.

###### Motivation for this change
I was building Docker images on a Debian box where the Nix store is owned by my user.  I noticed that many files had my UID:GID instead of root:root.

While playing with the fix, I also noticed that the mtimes were not reliable within the generated tarballs.  Once I fixed the timestamps, I started getting reproducible builds all the way the Docker image IDs.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24947
base-commit: a7d2be1471bb31bb047027aa0d3f06370926e0b8
