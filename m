From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireguard: unable to route all traffic through interface
Date: Fri, 30 Nov 2018 00:26:21 +0000
Message-ID: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm unable to route all traffic through a properly configured Wireguard interface using both `networking.wireguard` and wg-quick(8); when using `allowedIPs = [ "0.0.0.0/0" "::/0" ]` I'm unable to ping any system outside my own, except for my router.

If some other IP range is allowed, say `10.100.0.0/24`, I am able to ping the interface, but my traffic is not routed through it.

### Steps to reproduce
1. Store a valid Wireguard configuration in `/etc/wireguard/wg-test.conf` with `AllowedIPs = 0.0.0.0/0,::/0` under `[Peer]`.
2. Run `wg-quick up wg-test`.

Or alternatively:

1. Define a Wireguard interface via `networking.wireguard` with `allowedIps = [ "0.0.0.0/0" "::/0" ]`.
2. Rebuild system.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.83, NixOS, 18.09.1420.5d4a1a3897e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1420.5d4a1a3897e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51258
