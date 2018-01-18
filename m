From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No way to define the broadcast address for statically configured interfaces
Date: Thu, 18 Jan 2018 22:14:08 +0000
Message-ID: <34026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34026
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

So here:

https://github.com/NixOS/nixpkgs/blob/1dade8665a6d38fbab757f336aea1010ce1c811f/nixos/modules/tasks/network-interfaces.nix#L98-L117

… we have no way to define the broadcast address for the interface.

### Steps to reproduce

In `configuration.nix`:

```nix
{
  networking.interfaces.wlan0.ip4 = [{ address = "10.77.4.1"; prefixLength = 24; }];
}
```

And now the broadcast is set to `0`:

```
# ifconfig wlan0 | head -2
wlan0     Link encap:Ethernet  HWaddr 00:AA:AB:03:1C:D5
          inet addr:10.77.4.1  Bcast:0.0.0.0  Mask:255.255.255.0
```

… which makes the machine **not** respond to ARP requests, which is very bad if it’s a local network software router or similar.

@srhb suggests to use `networking.localCommands` to set it up yourself for now (thank you!).

## Technical details

 - system: `"armv7l-linux"`
 - host os: `Linux 4.14.0, NixOS, 18.03.git.b8f7027360 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03.git.b8f7027360"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34026
