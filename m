From: "seese" <seese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package buildbot is broken on aarch64
Date: Tue, 01 May 2018 17:25:12 +0000
Message-ID: <39819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39819
X-GitHub-Login: seese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Package buildbot is broken on aarch64 because some tests are aborted with TimeoutErrors.

[buildbot.log](https://github.com/NixOS/nixpkgs/files/1964573/buildbot.log)

https://hydra.nixos.org/build/72891629/nixlog/1

### Steps to reproduce

Try to install/build it on a Raspberry Pi 3.

## Technical details

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 4.15.18, NixOS, 18.03.132192.ce0d9d638de (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132192.ce0d9d638de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39819
