From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: novaImage: infinite recursion when using nix-build (nixos-unstable)
Date: Sun, 17 May 2015 13:04:15 +0000
Message-ID: <7869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7869
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to create a NixOS image to run on Openstack per [this wiki page](https://nixos.org/wiki/NixOS_and_OpenStack_Compute#Running_NixOS).

When I executed the `nix-build` command I received a infinite recursion error, see full output below: 

```
[rzetterberg@nixos:~]$ echo $NIXOS_CONFIG
/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/virtualisation/nova-config.nix
[rzetterberg@nixos:~]$ nix-build /nix/var/nix/profiles/per-user/root/channels/nixos/nixos -A config.system.build.novaImage --show-trace
error: while evaluating the attribute ‘config’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/lib/eval-config.nix":50:5:
while evaluating the attribute ‘config’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":82:25:
while evaluating ‘yieldConfig’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":69:29, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":68:16:
while evaluating ‘mergeModules’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":160:26, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":59:17:
while evaluating ‘mergeModules'’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":164:36, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":161:5:
while evaluating ‘concatMap’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":54:18, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":200:9:
while evaluating ‘fold’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":20:19, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":59:38:
while evaluating ‘fold'’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":23:15, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":27:8:
while evaluating ‘closeModules’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":86:27, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":54:16:
while evaluating anonymous function at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":88:49, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":49:19:
infinite recursion encountered
```
## My system

``` bash
[rzetterberg@nixos:~]$ nixos-version 
15.05pre61665.4c01e6d (Dingo)
[rzetterberg@nixos:~]$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7869
