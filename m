From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs pulls in mailutils, mariadb-connector and openssl-dev
Date: Tue, 31 Mar 2020 09:56:05 +0000
Message-ID: <83865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83865
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On a ZFS-enabled 20.03 system:

```
$ nix why-depends /run/current-system /nix/store/6ibqafpi22dkhdd1pb8d35z1kxvri5gp-openssl-1.1.1d-dev
/nix/store/ffchggmyb568733jqhd95y63r9knbhj3-nixos-system-nixos-20.03.20200328.b88ff46
└───activate: …bf2b22m-setup-etc.pl /nix/store/s5h0c7dzapaqd37mr226p3mag4z8smy4-etc/etc...if (( _localstatus > …
    → /nix/store/s5h0c7dzapaqd37mr226p3mag4z8smy4-etc
    └───etc/zfs/zed.d/zed.rc -> /nix/store/mzqv3glb7nrsjkdxz1hm9rdna8ns5nd4-etc-zed.rc
        → /nix/store/mzqv3glb7nrsjkdxz1hm9rdna8ns5nd4-etc-zed.rc
        └───/: …ZED_EMAIL_PROG="/nix/store/dirpf6jyhqhlk6vh0kv0g1h2c9mqbbqb-mailutils-3.8/bin/mail".…
            → /nix/store/dirpf6jyhqhlk6vh0kv0g1h2c9mqbbqb-mailutils-3.8
            └───bin/comsatd: …qb-mailutils-3.8/lib:/nix/store/16d91vilik4pj8qg10nd7zp1yzyp715p-mariadb-connector-c-3.1.5/lib/m…
                → /nix/store/16d91vilik4pj8qg10nd7zp1yzyp715p-mariadb-connector-c-3.1.5
                └───nix-support/propagated-build-inputs: …7pwa-curl-7.68.0-dev /nix/store/6ibqafpi22dkhdd1pb8d35z1kxvri5gp-openssl-1.1.1d-dev /ni>
                    → /nix/store/6ibqafpi22dkhdd1pb8d35z1kxvri5gp-openssl-1.1.1d-dev
lines 1-10/10 (END)
```

IMHO zed does not need the ability to send email by default. Also mariadb-connector should have a separate -dev output so that its `propagated-build-inputs` doesn't end up in the system closure.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83865
