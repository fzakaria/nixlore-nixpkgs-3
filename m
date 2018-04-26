From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sssd: version `LDB_1.1.30' not found
Date: Thu, 26 Apr 2018 21:01:48 +0000
Message-ID: <39572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39572
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to join an Active Directory domain using sssd.

```
warning: the following units failed: sssd.service
● sssd.service - System Security Services Daemon
   Loaded: loaded (/nix/store/v7n8wb27ywk8c1nw2n07kd2s739nkna2-unit-sssd.service/sssd.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Thu 2018-04-26 20:55:15 UTC; 194ms ago
  Process: 7935 ExecStart=/nix/store/apmma532f0n6rl53cksxwlzwqpzkybi5-unit-script/bin/sssd-start (code=exited, status=1/FAILURE)
Apr 26 20:55:15 nixos sssd_be[7955]: Unable to load module [ad] with path [/nix/store/i6zipl5jip4g8aisiihmac64h87ahq35-sssd-1.16.0/lib/sssd/libsss_ad.so]: /nix/store/dpp213nfxlnk2mrdw9965rji6y7rv4hz-ldb-1.1.27/lib/libldb.so.1: version `LDB_1.1.30' not found (required by /nix/store/b55k15898pk07pww1cnvq5awn04k3ddc-samba-4.7.6/lib/samba/libldbsamba-samba4.so)...
Apr 26 20:55:15 nixos sssd_be[7955]: Unable to load module ad
Apr 26 20:55:15 nixos sssd_be[7955]: Unable to setup data provider [1432158209]: Internal Error
Apr 26 20:55:15 nixos sssd_be[7955]: Could not initialize backend [1432158209]
Apr 26 20:55:15 nixos sssd[7940]: Process [luxo.local], definitely stopped!
Apr 26 20:55:15 nixos sssd[7940]: Exiting the SSSD. Could not restart critical service [luxo.local].
Apr 26 20:55:15 nixos sssd[7940]: Error removing pidfile! (2 [No such file or directory])
Apr 26 20:55:15 nixos systemd[1]: sssd.service: Control process exited, code=exited status=1
Apr 26 20:55:15 nixos systemd[1]: sssd.service: Failed with result 'exit-code'.
Apr 26 20:55:15 nixos systemd[1]: Failed to start System Security Services Daemon.
Hint: Some lines were ellipsized, use -l to show in full.
warning: error(s) occurred while switching to the new configuration
```

### Steps to reproduce

```nix
services.sssd = {
  enable = true;

  config = ''
[sssd]
domains = shadowutils

[domain/shadowutils]
id_provider = ad
access_provider = ad
autofs_provider = ad
chpass_provider = ad
  '';
};
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.35, NixOS, 18.03.132083.06c576b0525 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39572
