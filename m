From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] google-cloud-sdk: disable gce as a dependency by default (fixes #31369)
Date: Wed, 15 Nov 2017 17:49:28 +0000
Message-ID: <31709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31709
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The commit https://github.com/NixOS/nixpkgs/commit/b241bcf38881be764180c66fa9c713d0d44135c5 made `google-compute-engine` a dependency for `google-cloud-sdk` which make it impossible to build `google-cloud-sdk` on MacOS (https://github.com/NixOS/nixpkgs/issues/31679). In general, `google-compute-engine` is a package intended for GCE guest images and `google-cloud-sdk` needs `google-compute-engine` only when running on GCE.

This commit introduces a new attribute `forGceInstance` which controls whether `google-compute-engine` is included as a dependency and is `false` by default. Moreover, this commit includes the override for this package with `forGceInstance` set to true in the default NixOS configuration for GCE at nixos/modules/virtualisation/google-compute-image.nix.

Maintainers @stephenmw @zimbatm 

###### Things done

- [ ] Tested using sandboxing 
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change 
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31709
base-commit: 9939032e35bb144bc8f6b57ed6325089910f738c
