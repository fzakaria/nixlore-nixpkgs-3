From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update to docker 1.13.x
Date: Wed, 23 Nov 2016 16:41:15 +0000
Message-ID: <20656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20656
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`docker` 1.13.0 is going to be released next month (more or less). This shouldn't be merged before official release but gives time to review. This change the package quite a bit, so let me describe the changes :

- There is more binaries now : `docker`, `dockerd`, `docker-proxy`, `docker-runc`, `docker-containerd`, `docker-containerd-shim` and `docker-init` — from 5 projects : `docker/docker`, `docker/runc` (to follow docker release), `docker/containerd`, `docker-libnetwork` and `krallin/tini`.
- The package builds all the pieces itself instead of depending to other packages like `runc` and `containerd`. This makes sure we have the same binary (from the same git commit) than the official release and thus have no weird bugs because of version mismatch.
- The man pages of `docker` are in the process of beeing automatically generate so there is some missing man page in the current package. This aims to fix that as well (*still working on it*).
- This adds a `experimental` options to the `docker` service too – to start `docker` with experimental features (using `--experimental`).

There is still a few things to do :
- <del>[ ] Fix missing man pages</del> Currently, part of the manpages are generated in a docker container. I have no clean way to build manpage otherwise for now.. 😓
- [ ] Handle version and build time better (`docker version` and `docker info`)
  ```
   containerd version:  (expected: 03e5862ec0d8d3b3f750e19fca3ee367e13c090e)
   runc version: N/A (expected: 51371867a01c467f08af739783b8beafc154c4d7)
   init version: N/A (expected: 949e6facb77383876aeff8a6944dde66b3089574)
  ```
- [x] Update the package to `1.13.0` when released (and on each rc too)

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

- Update docker version to 1.13
- Build containerd, runc, tini, docker-proxy from the right
  version (little duplicated from conf in docker scripts)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20656
base-commit: f4f4200d9ad497efaf4366cfb95112aee20cc32e
