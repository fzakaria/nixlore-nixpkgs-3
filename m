From: "Magnap" <Magnap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MACVLAN test fails since 0e7358002679ad7f35d2bd99977b9f0e403d4de2
Date: Sat, 06 Jan 2018 16:30:22 +0000
Message-ID: <33527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33527
X-GitHub-Login: Magnap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `nixos.tests.networking.scripted.macvlan` test fails on Hydra and since it's part of `nixos:trunk-combined:tested `, it's holding back `nixos-unstable`.
I bisected through the changes in [the earliest build where it started failing](https://hydra.nixos.org/build/67073527) and it appears that [the above-mentioned commit](https://github.com/NixOS/nixpkgs/commit/0e7358002679ad7f35d2bd99977b9f0e403d4de2) is to blame, as it's the first bad commit.
For completeness, I checked [the commit immediately prior](0ea0e3cf719e2a238ecd5e9918cc30e2b642cce4) and the test succeeds there.

### Steps to reproduce

    git checkout 0e7358002679ad7f35d2bd99977b9f0e403d4de2
    nix-build -A nixos.tests.networking.scripted.macvlan nixos/release-combined.nix

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.11, NixOS, 18.03pre124015.f59a0f7f1a6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-stable-17.09.2631.0653b73bf61, nixos-18.03pre124015.f59a0f7f1a6"`
 - channels(magnap): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33527
