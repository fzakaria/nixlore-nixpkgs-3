From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The configure-from-EC2-userdata feature appears to have a rare race condition
Date: Wed, 15 Feb 2017 13:59:52 +0000
Message-ID: <22830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22830
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A while back we added a feature to NixOS to allow it to reconfigure itself from NixOS configuration in its EC2 metadata. At the time I didn't know how to make a `systemd` service that would survive calling `nixos-rebuild switch` in the middle of itself, so I stuck the reconfiguration service into a stage-2 bootscript. I think that's the root of this issue, since we don't have a good way to wait for the network to be fully up.

I've now had a couple of different failures of the initial `nixos-rebuild` call, [one](https://github.com/NixOS/nix/issues/1236) with a curl error 35 against `https://cache.nixos.org/nix-cache-info`, and more recently a curl error 6 (can't resolve host) against that same URL. Both of these cause `nixos-rebuild` to decide to bootstrap the system from scratch and in the latter case even caused that to fail because it still couldn't resolve the DNS names of the source and bootstrap tarballs it wanted to download.

I'll probably look into converting the bootup rebuilder into a proper `systemd` unit that depends on `network-online.target` or something like that, unless anyone has better suggestions. I'd like to squeeze this into 17.03, and possibly backport it to 16.09 if people think that's worthwhile.

### Steps to reproduce

1. Be very unlucky (this is **important**)
2. Spin up a NixOS 16.09 AMI (we're using `ami-854ca593` for `us-east-1`) with any valid NixOS EC2 user-data you want
3. Log into the box, check `systemctl -k`, notice a line that resembles `stage-2-init: download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/nix-cache-info’`

## Technical details

* System: various versions, ranging from 16.09, but I've tried it against unstable too
* Nix version: 1.11.6
* Nixpkgs version: 16.09.1508.3909827, but also other unstable versions after that

cc @edolstra @rbvermaa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22830
