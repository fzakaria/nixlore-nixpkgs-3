From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: singularity: upgrade to v3.0.0
Date: Sat, 27 Oct 2018 14:23:56 +0000
Message-ID: <49269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49269
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we have `singularity` v2.6.0:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/singularity/default.nix

Upstream has released a `v3.0.0`, with a number of new features, including support for OCI images, Docker images, and so on:
https://github.com/sylabs/singularity/blob/master/CHANGELOG.md

It looks like upstream has ported the code from C to go, so upgrading the package may require some effort.  Also, we're  using at least one of the removed API functions here, so we'll need some refactoring:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/singularity-tools/default.nix#L96

I haven't used singularity before, but I'm interested in its rootless no-daemon functionality, and some of its new features might help me test with my docker containers.  Any interest in helping out with the upgrade + testing, @jbedo?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49269
