From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpx-viewer: avoid generating a mime database
Date: Wed, 31 Jul 2019 13:18:27 +0000
Message-ID: <65656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65656
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Installing this package conflicts with environments where the mime
database and the desktop database are already present.

Plus, there is no reason for a single package to generate such
databases. I guess the reason this is in the build system is to help dev
installing correctly the app in their (mutable) system.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @dotlambda (maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65656
base-commit: 4f6bd588662fe4221b2c12a0fd3918e0e6f98cd8
