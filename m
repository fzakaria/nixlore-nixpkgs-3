From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pulseaudio module broken on aarch64
Date: Wed, 15 May 2019 23:42:15 +0000
Message-ID: <61571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61571
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`Package ‘aften-0.0.8’ in /nix/store/7psnkxhzzjxw504kj4z9fi1m41s8yjqr-nixos-19.09pre179307.bc94dcf5002/nixos/pkgs/development/libraries/aften/default.nix:16 is not supported on ‘aarch64-unknown-linux-gnu’, refusing to evaluate.`

aften was always broken on aarch64. In this commit, aften is added as a dependency for jack2 also on Linux:
https://github.com/NixOS/nixpkgs/commit/6e7cc807ffa7549ea089a9599d1d73536365fbdd
The pulseaudio module uses alsaPlugins in its config file, which in turn depends on jack2 which depends on aften.

### Steps to reproduce

`hardware.pulseaudio.enable = true;` on an aarch64 linux machine

## Technical details

 - system: `"aarch64-linux"`
 - host os: `Linux 4.14.98, NixOS, 19.09pre179307.bc94dcf5002 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172619.f5493bf6145, stable-19.03.172619.f5493bf6145"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61571
