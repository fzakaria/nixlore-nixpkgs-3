From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.nginx sometimes fails to restart correctly
Date: Wed, 22 Nov 2017 00:35:58 +0000
Message-ID: <31922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31922
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I run nginx inside a NixOS container, bound to port 443.  Sometimes, when doing a rebuild, the rebuild of the nginx service inside the container fails to shut down the old nginx process, and when the new one gets started it fails to bind to the address, as it's already in use.  Manually killing the old process works as a manual solution.

### Steps to reproduce

1. Setup an nginx service inside a NixOS container
2. Repeatedly make changes to it and rebuild switch, causing NixOS to stop and start the service
3. Monitor the container's journal for nginx from inside the container (journalctl -fu nginx.service)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 17.09.2034.78eed74497 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2034.78eed74497, unstable-18.03pre120031.7ebacd1a43, nixpkgs-17.09.2034.78eed74497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31922
