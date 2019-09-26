From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 2 network manager services linked - network manager does not start
Date: Thu, 26 Sep 2019 15:58:27 +0000
Message-ID: <69547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69547
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There seems to be a bug with the network manager on the latest unstable channel, which prevents the network manager service from startup

**To Reproduce**
Steps to reproduce the behavior:
1. boot the system
2. systemctl status network-manager
```
● network-manager.service - Network Manager
   Loaded: error (Reason: Unit network-manager.service failed to load properly: File exists.)
   Active: inactive (dead)
     Docs: man:NetworkManager(8)

Sep 26 17:47:17 foo systemd[1]: network-manager.service: Two services allocated for the same bus name org.freedesktop.NetworkManager, refusing operation.

```
**Expected behavior**
The network manager starts.

**Additional context**
relevant entries in nix conf:
```nix
    networkmanager = { 
      # enable the network manager
      enable = true; 
      appendNameservers = [ "censored1" "censored2" ];
      unmanaged = [ 
        "interface-name:usbbr0"
        "interface-name:virbr*"
        "interface-name:vnet*"
        "interface-name:ve-*"
        "interface-name:inetVL*"
      ];  

    };  
```


**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.16, NixOS, 20.03pre193829.f0fec244ca3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(foo): `""`
 - channels(root): `"nixos-20.03pre193829.f0fec244ca3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- networkmanager

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69547
