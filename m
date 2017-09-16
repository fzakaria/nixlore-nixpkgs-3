From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/krb5: database_name needs to be configurable in order to add principals
Date: Sat, 16 Sep 2017 04:03:13 +0000
Message-ID: <29454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29454
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm just looking into Kerberos and struggling to create a principal because `krb5_util` tries to write to `/nix/store`.

### Steps to reproduce

```
root@hoshijiro> kdb5_util -r HOSHIJIRO.LAN create -s
Loading random data
Initializing database '/nix/store/03r5a4szk0vy5598hwd4fr9ssriws03s-krb5-1.15/var/krb5kdc/principal' for realm 'HOSHIJIRO.LAN',
master key name 'K/M@HOSHIJIRO.LAN'
You will be prompted for the database Master Password.
It is important that you NOT FORGET this password.
Enter KDC database master key:
Re-enter KDC database master key to verify:
kdb5_util: Read-only file system while creating database '/nix/store/03r5a4szk0vy5598hwd4fr9ssriws03s-krb5-1.15/var/krb5kdc/principal'
```

## Technical details

* System: 18.03pre-git (Impala)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: 17.03.1517.849b5a5193
* Sandboxing enabled: false

[MIT Kerberos docs](https://web.mit.edu/kerberos/krb5-devel/doc/admin/install_kdc.html) say: 

```
If the default location does not suit your setup,
explicitly configure the following values:
   database_name = /var/krb5kdc/principal
   key_stash_file = /var/krb5kdc/.k5.ATHENA.MIT.EDU
   acl_file = /var/krb5kdc/kadm5.acl
```

It looks like this has to be done per-realm.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29454
