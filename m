From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dockerTools.pullImage: Skopeo pulls images by digest
Date: Tue, 03 Apr 2018 09:05:08 +0000
Message-ID: <38371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38371
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[EDITED]

Skopeo is used to pull images from a Docker registry (instead of a
Docker daemon inside a VM).

An image reference is specified with its name, its digest. The digest is an immutable image identifier (unlike image name
and tag).

Skopeo can be used to get the Digest of an image, for instance:
`skopeo inspect docker://docker.io/nixos/nix:1.11 | jq -r '.Digest'`

I still have to
- [x] update nixpkgs manual

but I would prefer to have some feedback first.

Note: six months ago, I already tryied to use Skopeo to pull images but these patches have been reverted because the Skopeo output format was not compliant with the Docker legacy format (it broke several script/tests). The latest Skoepo version is now compliant with it.
The `onTopOfPulledImage` docker test has been added to validate this change.

cc @Profpatsch @kuznero @gilligan

###### Motivation for this change
Remove VM needs and pull with digest. This also fixes #29271.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38371
base-commit: 89e995d215172f3d1dccbb7eb13c2a5703ad1840
