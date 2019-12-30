From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?mounting_NFS_=E2=80=93_unit_rpcstatd.service_not_found?=
Date: Mon, 30 Dec 2019 00:09:56 +0000
Message-ID: <76671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76671
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone,

**Describe the bug**
On latest NixOS (with [nfs-utils-2.4.1](https://nixos.org/nixos/packages.html?channel=nixos-19.09&query=nfs-utils-2.4.1) and `services.rpcbind.enable` set to `true`), mounting NFS in a terminal gives an `rpcstatd.service` error.
It’s working flawlessly when automounted via `fileSystems`, but I’m not always on my local network with my laptop, so I need to mount my NFS folders by hand.

**To Reproduce**
```console
[tcip@tlap:~]$ sudo mount -t nfs /path/to/network/folder /path/to/mount/point
Failed to start rpc-statd.service: Unit rpc-statd.service not found.
mount.nfs: rpc.statd is not running but is required for remote locking.
mount.nfs: Either use '-o nolock' to keep locks local, or start statd.

[tcip@tlap:~]$ systemctl status rpcbind.service 
● rpcbind.service - RPC Bind
   Loaded: loaded (/nix/store/lhibl3d0wp3pz5gwg0vjw5diai5x8x80-rpcbind-1.2.5/etc/systemd/system/rpcbind.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/0blmb8c2axj0s7xxpkh36p5fifzjalcm-system-units/rpcbind.service.d
           └─overrides.conf
   Active: active (running) since Wed 2019-12-18 00:18:26 CET; 13min ago
     Docs: man:rpcbind(8)
 Main PID: 508 (rpcbind)
       IP: 0B in, 0B out
    Tasks: 1 (limit: 4915)
   Memory: 4.0M
      CPU: 16ms
   CGroup: /system.slice/rpcbind.service
           └─508 /nix/store/lhibl3d0wp3pz5gwg0vjw5diai5x8x80-rpcbind-1.2.5/sbin/rpcbind -w -f
```

**Expected behavior**
NFS mounting should work with remote locking, whether by script or automounted.

**Additional context**
See more information on NixOS’ Discourse:
+ [my topic](https://discourse.nixos.org/t/how-to-activate-rpc-statd-service-mounting-nfs/5166) – where I’ve started to seek help on this problem, and I’ve been counseled to open an issue here.
+ [my older (and messier) one](https://discourse.nixos.org/t/nfs-mounting-script-rpc-statd-service-error/5125) – where you can get more on my configuration.

**Metadata**
```console
[tcip@tlap:~]$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.6, NixOS, 19.09.1690.0d9055a2ac2 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1690.0d9055a2ac2, musnix"`
 - channels(tcip): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Thanks to all for your tremendous work and all the best,
Thomas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76671
