From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs pulls in mailutils, mariadb-connector and openssl-dev
Date: Mon, 28 Sep 2020 17:34:55 +0000
Message-ID: <83865.c700178820@nixpkgs.nixlore.dev>
In-Reply-To: <83865@nixpkgs.nixlore.dev>
References: <83865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83865#issuecomment-700178820
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems still important:

```
$ nix why-depends -f. zfs mariadb-connector-c
/nix/store/q9rfl32v8pg5ds04vihjnxc66kgg1vhf-zfs-user-0.8.4
╚═══libexec/zfs/zpool.d/ata_err: …l-linux-2.36-bin/bin:/nix/store/199wsmgs0r2q5gkwmvvs1r5pj7k0gvdx-smartmontools-7.1/bin:/nix/stor…
    => /nix/store/199wsmgs0r2q5gkwmvvs1r5pj7k0gvdx-smartmontools-7.1
    ╚═══bin/smartctl: …' '--with-scriptpath=/nix/store/0ghjrxb72cgy1632bk3y06675n02qnmb-mailutils-3.9/bin:/nix/store/6l…
        => /nix/store/0ghjrxb72cgy1632bk3y06675n02qnmb-mailutils-3.9
        ╚═══bin/comsatd: …mb-mailutils-3.9/lib:/nix/store/lkf7z47kn3xizjarhs2b61qk07fw5yfy-mariadb-connector-c-3.1.8/lib/m…
            => /nix/store/lkf7z47kn3xizjarhs2b61qk07fw5yfy-mariadb-connector-c-3.1.8
```


And:

```
$ nix why-depends -f. zfs openssl.dev
/nix/store/q9rfl32v8pg5ds04vihjnxc66kgg1vhf-zfs-user-0.8.4
╚═══libexec/zfs/zpool.d/ata_err: …l-linux-2.36-bin/bin:/nix/store/199wsmgs0r2q5gkwmvvs1r5pj7k0gvdx-smartmontools-7.1/bin:/nix/stor…
    => /nix/store/199wsmgs0r2q5gkwmvvs1r5pj7k0gvdx-smartmontools-7.1
    ╚═══bin/smartctl: …' '--with-scriptpath=/nix/store/0ghjrxb72cgy1632bk3y06675n02qnmb-mailutils-3.9/bin:/nix/store/6l…
        => /nix/store/0ghjrxb72cgy1632bk3y06675n02qnmb-mailutils-3.9
        ╚═══bin/comsatd: …mb-mailutils-3.9/lib:/nix/store/lkf7z47kn3xizjarhs2b61qk07fw5yfy-mariadb-connector-c-3.1.8/lib/m…
            => /nix/store/lkf7z47kn3xizjarhs2b61qk07fw5yfy-mariadb-connector-c-3.1.8
            ╚═══nix-support/propagated-build-inputs: …rija-curl-7.72.0-dev /nix/store/lwcrmj44j6s5ww3j0ybar2jc7kf9ddzq-openssl-1.1.1g-dev /nix/store/y…
                => /nix/store/lwcrmj44j6s5ww3j0ybar2jc7kf9ddzq-openssl-1.1.1g-dev
```

And:

```
$ nix why-depends -f. zfs mailutils
/nix/store/q9rfl32v8pg5ds04vihjnxc66kgg1vhf-zfs-user-0.8.4
╚═══libexec/zfs/zpool.d/ata_err: …l-linux-2.36-bin/bin:/nix/store/199wsmgs0r2q5gkwmvvs1r5pj7k0gvdx-smartmontools-7.1/bin:/nix/stor…
    => /nix/store/199wsmgs0r2q5gkwmvvs1r5pj7k0gvdx-smartmontools-7.1
    ╚═══bin/smartctl: …' '--with-scriptpath=/nix/store/0ghjrxb72cgy1632bk3y06675n02qnmb-mailutils-3.9/bin:/nix/store/6l…
        => /nix/store/0ghjrxb72cgy1632bk3y06675n02qnmb-mailutils-3.9
```
