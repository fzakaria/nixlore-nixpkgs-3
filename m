From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Reloadable containers
Date: Tue, 22 Aug 2017 12:24:02 +0000
Message-ID: <28465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28465
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This makes declarative containers truly reloadable (container config changes are applied on `nixos-rebuild switch`). Current code already declares it:

https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/nixos/modules/virtualisation/containers.nix#L488

https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/nixos/modules/virtualisation/containers.nix#L540

Original author: @chrisfarms in https://github.com/NixOS/nixpkgs/pull/3021/commits/6e36619b277f78ece1bb81b79b5651897e46a2bf
Most of stuff from that commit has already been ported.

### Details
There is indeed a bug in how `switch-to-configuraiton.pl` detects template instances. That's why systemd units for containers were never considered as changed and so never where reloaded.

This obviously doesn't do anything to imperative containers.

### Pitfalls

In current state containers suffer from the long-running problem - when to restart and when to reload. Because this change makes containers "reloadable-only" (was "never restart, never reload"), it imposes several problems:
- when you change bind-mounts container won't be restarted to reflect that
- network can go down in containers (https://github.com/NixOS/nixpkgs/issues/26342), so restart required
- `journalctl` won't show container reload logs without `-M $container_name_here`
- it makes activation phase slower when there are a lot of containers

###### Things done

[x] Test in production
[x] Nixos test for this stuff
[ ] Release notes update

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28465
base-commit: 49fb3b9313be092c65259a17f99bb1727b652ede
