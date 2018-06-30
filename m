From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Containers detached from bridge upon configuration update
Date: Sat, 30 Jun 2018 20:50:24 +0000
Message-ID: <42828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42828
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Containers attached to a declaratively-created bridge aren't re-attached when the bridge configuration is changed and `bridge-netdev.service` is restarted.

It is necessary to restart (not reload) containers manually to attach them back to the bridge and recover networking.

Automatic restart of the bridge service unit is also triggered by some automatic system updates for example.


### Steps to reproduce

* Declare a bridge:
```
  networking.bridges.br.interfaces = []; # veth are created and added upon container startup.
                                         # declaration is necessary to set an IP address
  networking.interfaces.br.ipv4.addresses = [ { address = "10.0.0.1"; prefixLength = 24; } ];
```

* Declare a container attached to the bridge:
```
  containers.test = {
    autoStart = true;
    privateNetwork = true;
    hostBridge = "br";
    localAddress = "10.0.0.2/24";
  };
```

* Activate the new configuration: `# nixos-rebuild switch`

* `# brctl show br`: __the veth of the container is listed in the bridged interfaces.__

* Make any change causing `br-netdev.service` to be restarted (destroying and recreating the bridge).

* `# brctl show br`: __the veth of the container isn't listed anymore in the bridged interfaces.__


## Technical details

```
# nix-shell -p nix-info --run "nix-info -m"                                             
 - system: `"x86_64-linux"`                                                                                 
 - host os: `Linux 4.14.52, NixOS, 18.03.132803.2f06e04b74e (Impala)`                                       
 - multi-user?: `yes`                                                                                       
 - sandbox: `no`                                                                                            
 - version: `nix-env (Nix) 2.0.4`                                                                           
 - channels(root): `"nixos-18.03.132803.2f06e04b74e"`                                                       
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42828
