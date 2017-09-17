From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nfs-utils: rpc-gssd will never start
Date: Sun, 17 Sep 2017 23:03:59 +0000
Message-ID: <29509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29509
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `rpc-gssd` service has a `ConditionPathExists` clause that can never be met, because it's looking for stateful data inside `/nix/store`:

```
root@hoshijiro> systemctl status rpc-gssd.service -l | cat                                                        /mnt/home/eqyiel
● rpc-gssd.service - RPC security service for NFS client and server
   Loaded: loaded (/nix/store/i50nrgfy858ni0lnmr2my8hfi44ybhp0-nfs-utils-2.1.1/etc/systemd/system/rpc-gssd.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/4sxcidmldhxrh4n5ckxd63a92gvzpfll-system-units/rpc-gssd.service.d
           └─overrides.conf
   Active: inactive (dead)
Condition: start condition failed at Sun 2017-09-17 19:29:51 ACST; 6min ago
           └─ ConditionPathExists=/nix/store/i50nrgfy858ni0lnmr2my8hfi44ybhp0-nfs-utils-2.1.1/etc/krb5.keytab was not met
```

I assume it's supposed to be like the `auth-rpcgss-module` service, which looks for the same file in `/etc`.s
```
root@hoshijiro> systemctl status auth-rpcgss-module.service -l | cat                                              /mnt/home/eqyiel
● auth-rpcgss-module.service - Kernel Module supporting RPCSEC_GSS
   Loaded: loaded (/nix/store/i50nrgfy858ni0lnmr2my8hfi44ybhp0-nfs-utils-2.1.1/etc/systemd/system/auth-rpcgss-module.service; linked; vendor preset: enabled)
   Active: inactive (dead)
Condition: start condition failed at Sun 2017-09-17 19:29:51 ACST; 6min ago
           └─ ConditionPathExists=/etc/krb5.keytab was not met
```

### Steps to reproduce

Set `services.nfs.server.enable = true;`, `services.kerberos_server.enable = true;` and add `nfs` to `boot.initrd.supportedFilesystems` (I'm not sure if that last part is relevant).

## Technical details

* System: 18.03pre-git (Impala)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: 17.03.1517.849b5a5193
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29509
