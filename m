From: "bchallenor" <bchallenor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide official NixOS docker image to bootstrap install from other distributions
Date: Tue, 20 Mar 2018 19:38:34 +0000
Message-ID: <37485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37485
X-GitHub-Login: bchallenor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, an official NixOS Docker image would be the best way to solve https://github.com/NixOS/nixpkgs/issues/9884, to bootstrap nixos-install on a non-NixOS host.

There is already a Nix image on the Docker Hub, as built by [this Dockerfile](https://github.com/NixOS/nix/blob/master/misc/docker/Dockerfile). For NixOS, though, it probably makes more sense to build the image on NixOS (rather than via a Dockerfile), because NixOS knows how to build itself already.

But this creates a bootstrapping problem for people who don't have NixOS yet, so it would be nice if such an image was published somewhere publically.

Hydra is already building a [NixOS container tarball](https://hydra.nixos.org/job/nixos/release-18.03/nixos.containerTarball.x86_64-linux). Would it be possible to:

- Push this image to Docker Hub as part of the release process, or
- Host a Docker registry on nixos.org to make released images accessible to Docker, or
- Release the container tarball alongside the [other installation artifacts](https://nixos.org/channels/nixos-unstable), so that users can manually import it via `docker import`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37485
