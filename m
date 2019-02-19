From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildbot tests failing on 18.09
Date: Tue, 19 Feb 2019 14:12:24 +0000
Message-ID: <56053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56053
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The tests for `buildbot` seem to be failing. Full test error output is [here](https://gist.github.com/livnev/37d9566b8721afabeb04dd92962d511d). Modifying `doCheck = false;` in the derivation for `buildbot` works as a band aid. However, the package is written in such a way that I couldn't figure out how to override the `doCheck` attribute, so my only option seemed to be to use a custom `nixpkgs` :disappointed: 

### Steps to reproduce

Try to install `buildbot-full`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.13, NixOS, 18.09.2203.9bd45dddf81 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(lev): `""`
 - channels(root): `"nixos-18.09.2203.9bd45dddf81"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56053
