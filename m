From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel is not supported on darwin
Date: Sun, 20 Nov 2016 18:02:07 +0000
Message-ID: <20579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20579
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Bazel is marked "broken" for darwin. Forcing it yields a failed assertion:
```
nix-env -i bazel --show-trace
installing ‘bazel-0.3.2’
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘bazel-0.3.2’ at /nix/store/wi4y04kphl122mdq8zp76c1bw5azr7h2-nixpkgs-17.03pre95946.1fec301/nixpkgs/pkgs/development/tools/build-managers/bazel/default.nix:25:5:
while evaluating the attribute ‘buildCommand’ of the derivation ‘bazel-bootstrap-env’ at /nix/store/wi4y04kphl122mdq8zp76c1bw5azr7h2-nixpkgs-17.03pre95946.1fec301/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute ‘text’ of the derivation ‘bazel-bootstrap-env-init’ at /nix/store/wi4y04kphl122mdq8zp76c1bw5azr7h2-nixpkgs-17.03pre95946.1fec301/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute ‘buildCommand’ of the derivation ‘bazel-bootstrap-env-fhs’ at /nix/store/wi4y04kphl122mdq8zp76c1bw5azr7h2-nixpkgs-17.03pre95946.1fec301/nixpkgs/pkgs/build-support/build-fhs-userenv/env.nix:183:3:
while evaluating the attribute ‘pkgs’ of the derivation ‘bazel-bootstrap-env-usr-target’ at /nix/store/wi4y04kphl122mdq8zp76c1bw5azr7h2-nixpkgs-17.03pre95946.1fec301/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating ‘callPackageWith’ at /nix/store/wi4y04kphl122mdq8zp76c1bw5azr7h2-nixpkgs-17.03pre95946.1fec301/nixpkgs/lib/customisation.nix:95:35, called from /nix/store/wi4y04kphl122mdq8zp76c1bw5azr7h2-nixpkgs-17.03pre95946.1fec301/nixpkgs/pkgs/top-level/all-packages.nix:7100:11:
while evaluating ‘makeOverridable’ at /nix/store/wi4y04kphl122mdq8zp76c1bw5azr7h2-nixpkgs-17.03pre95946.1fec301/nixpkgs/lib/customisation.nix:54:24, called from /nix/store/wi4y04kphl122mdq8zp76c1bw5azr7h2-nixpkgs-17.03pre95946.1fec301/nixpkgs/lib/customisation.nix:99:8:
while evaluating anonymous function at /nix/store/wi4y04kphl122mdq8zp76c1bw5azr7h2-nixpkgs-17.03pre95946.1fec301/nixpkgs/pkgs/development/libraries/glibc/default.nix:1:1, called from /nix/store/wi4y04kphl122mdq8zp76c1bw5azr7h2-nixpkgs-17.03pre95946.1fec301/nixpkgs/lib/customisation.nix:56:12:
assertion failed at /nix/store/wi4y04kphl122mdq8zp76c1bw5azr7h2-nixpkgs-17.03pre95946.1fec301/nixpkgs/pkgs/development/libraries/glibc/default.nix:8:1
```
### Steps to reproduce
```
nix-env -i bazel
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

OSX Sierra

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.4

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

17.03pre95946.1fec301

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20579
