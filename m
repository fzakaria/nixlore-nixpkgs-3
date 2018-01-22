From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium + enableWideVine segfaults
Date: Mon, 22 Jan 2018 01:48:40 +0000
Message-ID: <34123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34123
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running a `chromium`, built with `enableWideVine`, it segfaults:

This is a follow-up to https://github.com/NixOS/nixpkgs/issues/22333 and https://github.com/NixOS/nixpkgs/pull/29640

### Steps to reproduce

`$(nix-build --no-out-link -E '(import <nixpkgs {}).chromium.override{enableWideVine=true;}')/bin/chromium --user-data-dir=/tmp/chrwd`

https://gist.github.com/bendlas/894e15a3561837ed55a322ff818b15ea

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.13, NixOS, 18.03pre-git (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): https://github.com/bendlas/nixpkgs/commit/ff09961f9bfe8be47b3d0744a531b54576dc240f
 - nixpkgs: `/etc/nixos/pkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34123
