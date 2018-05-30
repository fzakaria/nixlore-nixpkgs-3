From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fail2ban is not creating the iptables firewall chains
Date: Wed, 30 May 2018 06:19:26 +0000
Message-ID: <41246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41246
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using iptables, fail2ban works by adding chains into which it inserts rules. According to the configuration (ex. `/etc/fail2ban/action.d/iptables.conf`) fail2ban should be creating chains with the prefix "f2b"

These chains are not being created, so although fail2ban is logging IPs those IPs are not being blocked.

## How to reproduce

To reproduce, add `services.fail2ban.enable = true;` to `configuration.nix`, do the `nixos-rebuild` dance, and check your firewall chains with `iptables -L`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.09pre140920.5b468ea6b1d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.09pre140920.5b468ea6b1d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41246
