From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox has broken U2F support
Date: Thu, 08 Feb 2018 18:11:04 +0000
Message-ID: <34747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34747
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
U2F 2-factor authentication fails when using the Nix firefox build. [A similar issue](https://bugs.launchpad.net/ubuntu/+source/firefox/+bug/1741768) has been reported for ubuntu, so it's probably not just us. Chromium authenticates successfully on the same system; udev rules are set correctly.

### Steps to reproduce

1. Navigate to https://demo.yubico.com/u2f?tab=register
2. Enter made-up credentials and press "Next"
3. See `Exception: FIDO Client error: 1 (OTHER ERROR)`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.72, NixOS, 17.09.2961.3d985c45905 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2961.3d985c45905"`
 - channels(ralith): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34747
