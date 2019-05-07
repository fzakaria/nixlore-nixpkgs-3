From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zerotierone doesn't leave networks if they are removed from nix config
Date: Tue, 07 May 2019 08:53:57 +0000
Message-ID: <61079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61079
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Once a network was added, it must be manually removed by `sudo zerotier-cli leave $NETWORK_ID`. I think it would be preferable for the relevant module to remove all not explicitly listed networks - otherwise this config option won't be pure even after the initial generation of a peer id.

### Steps to reproduce

1. Add a new network to `services.zerotierone.joinNetworks`
2. `nixos-rebuild test`
3. Remove the network from `services.zerotierone.joinNetworks`
4. `nixos-rebuild test`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 19.03.172470.a177da6b86e (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172470.a177da6b86e"`
 - channels(wucke13): `"nixos-unstable-19.09pre175916.1fc591f9a5b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61079
