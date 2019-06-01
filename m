From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.interfaces.<name?>.proxyARP doesn't enable IPv4 forwarding
Date: Sat, 01 Jun 2019 02:19:11 +0000
Message-ID: <62339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62339
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When setting proxy_ARP currently ip-routing is only set for ipv6, but not for ipv4.

### Steps to reproduce
Set proxy_ARP on an interface and check wether ``/proc/sys/net/ipv4/ip_forward``  is set to 1.


## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.09pre177086.0620e0fdbf4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre177086.0620e0fdbf4"`
 - channels(louis): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62339
