From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: network-manager.service: Two services allocated for the same bus name org.freedesktop.NetworkManager, refusing operation.
Date: Thu, 03 Oct 2019 04:01:37 +0000
Message-ID: <70301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70301
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After latest update "nixos-rebuild switch --upgrade" network-manager is not starting 
error:
```
~> systemctl status network-manager.service
network-manager.service - Network Manager
   Loaded: error (Reason: Unit network-manager.service failed to load properly: File exists.)
   Active: inactive (dead)
     Docs: man:NetworkManager(8)

Oct 03 10:18:50 nixos systemd[1]: network-manager.service: Two services allocated for the same bus name org.freedesktop.NetworkManager, refusing operation.
```

Somehow this is not affecting network connectivity. both wireless and eth works


**To Reproduce**
In /etc/nixos/configuration.nix

```
    networking = {
      hostName = "nixos";
      networkmanager.enable = true;
      nameservers = [ "8.8.8.8" "8.8.4.4" ];
      enableIPv6 = false;
      nat = {
        enable = true;
        internalInterfaces = ["ve-+"];
        externalInterface = "enp0s31f6";
      };
   };
```

Note: pkgs network-manager is not installed in  environment.systemPackages 

**Expected behaviour**
network-manager should be running as before update of the system 

**Additional context**
no changes in configuration have been done prior to the issue

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.1, NixOS, 19.09beta554.6bce1acd26f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09beta554.6bce1acd26f, unstable-20.03pre193781.d484f2b7fc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70301
