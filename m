From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: L2TP VPN "Cannot create run-dir " / how to restart network-manager with the latest derivations
Date: Fri, 06 Oct 2017 03:36:25 +0000
Message-ID: <30147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30147
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to fix L2TP plugin (https://github.com/nm-l2tp/network-manager-l2tp) to create a VPN (hence I updated it from 1.2.4 to 1.2.8 IIRC). 
Currently it fails with
 `VPN connection: failed to connect: 'Cannot create run-dir /nix/store/f7bpngi5igcgsydlwhvbh7ryw5fk5zcf-NetworkManager-l2tp-gnome-1.2.8/var/run`

I am trying to adjust the ./configure settings to make it work but the problem is that I am not sure how to restart network-manager to test my l2tp plugin changes. 
`sudo nixos-rebuild switch` seems to build the new derivation but restarting network manager seems to run with the old derivation (hash remains the same). I don't mind fixing the derivation but having to reboot to test it is a pain.

### Steps to reproduce
fetch the branch from https://github.com/teto/nixpkgs/tree/l2tp, configure an l2tp vpn then
sudo nixos-rebuild switch

## Technical details

nixos-version=18.03.git.44c1619 (Impala)
nix version: nix-env (Nix) 1.11.15
Nixpkgs version: "18.03.git.44c1619fc6M"
sandboxing disabled

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30147
