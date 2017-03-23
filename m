From: "mwasilew2" <mwasilew2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-locatedb.service cannot create /var/cache
Date: Thu, 23 Mar 2017 20:24:09 +0000
Message-ID: <14132.c288848805@nixpkgs.nixlore.dev>
In-Reply-To: <14132@nixpkgs.nixlore.dev>
References: <14132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14132#issuecomment-288848805
X-GitHub-Login: mwasilew2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VERSION="16.09.1836.067e66a (Flounder)"
nix-env (Nix) 1.11.7


works fine if updatedb is used with --output and later locate is used with --database

when invoked by root in a login shell, updatedb tries to write to:
/nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/var/locatedb.n: Read-only file system

when invoked by user in a login shell, updatedb tries to write to:
/nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/var/locatedb.n: Read-only file system

this path comes from updatedb shell script which was modified in nix (this line is different in the gnu sources):
186: ${LOCATE_DB=/nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/var/locatedb}


systemd service seems to be updating the db:
```
# locate exim.conf
/etc/exim.conf
/nix/var/log/nix/drvs/0g/7hasymja4a0k6wvc1hnpi2mlpadil1-etc-exim.conf.drv.bz2
/nix/var/log/nix/drvs/1j/m8jsca38jfa899pp489prfih91pqg0-etc-exim.conf.drv.bz2
/nix/var/log/nix/drvs/ba/j0f69giq69dfyjw05b5amq9cwn56pw-etc-exim.conf.drv.bz2
/nix/var/log/nix/drvs/dh/nb6l5bnkakg0blbv92lmlschh29y2r-etc-exim.conf.drv.bz2
/nix/var/log/nix/drvs/km/anvw1lrp11macxvsg0wwnpspkhqzrh-etc-exim.conf.drv.bz2
/nix/var/log/nix/drvs/wa/qsillqlq2d24sn4xzy2jqiv1734nsl-etc-exim.conf.drv.bz2
/nix/var/log/nix/drvs/zx/iw787q71hs8nnw0yqd9m4ykb47l31v-etc-exim.conf.drv.bz2
```

but doesn't have access to some dirs:
```
# locate --database=locatedb.file exim.conf
/etc/exim.conf
/home/michal/exim.conf
/home/michal/exim.conf.no_com
/nix/store/0g7hasymja4a0k6wvc1hnpi2mlpadil1-etc-exim.conf.drv
/nix/store/1jm8jsca38jfa899pp489prfih91pqg0-etc-exim.conf.drv
/nix/store/1xxr1c5w41x0yb59vjials9wcbwv6h1p-etc/etc/exim.conf
/nix/store/6p9wws79cx2as5rqqalnvvxdk0sc6h8y-etc-exim.conf
/nix/store/75rywf64wb0qdgwhs3jwd6vny38iazd5-etc/etc/exim.conf
/nix/store/826is9r0rh9wjxlm39pjif6qsbjrdv0c-etc-exim.conf
/nix/store/baj0f69giq69dfyjw05b5amq9cwn56pw-etc-exim.conf.drv
/nix/store/c25bnxrmq8imyyvzyzi1hsivv879wckw-etc-exim.conf
/nix/store/d977s6zbj07kawddw8cmv573184zs31z-etc/etc/exim.conf
/nix/store/d9rx1dcr24ic5dnpsi7mg5iiar5ilmbw-etc-exim.conf
/nix/store/dhnb6l5bnkakg0blbv92lmlschh29y2r-etc-exim.conf.drv
/nix/store/gy08apx603iy8a1wczycmxvbn5yi8ir8-etc/etc/exim.conf
/nix/store/kmanvw1lrp11macxvsg0wwnpspkhqzrh-etc-exim.conf.drv
/nix/store/l2s6chqc06cwxrpn16kvpfw4i0rix2bb-etc-exim.conf
/nix/store/lzg0zxa923hxc5rva8nrhhwl610nkzl6-etc/etc/exim.conf
/nix/store/npn2x695vbld3awm04qkgm4z9pfm9ffv-etc/etc/exim.conf
/nix/store/pljfwlpx2chvcw5840xr7bdd3dx4h2wk-etc-exim.conf
/nix/store/waqsillqlq2d24sn4xzy2jqiv1734nsl-etc-exim.conf.drv
/nix/store/wikn3djlgsk1qscnn0zzj0q4jvc7hv35-etc/etc/exim.conf
/nix/store/xdkf7xyn3yhkpdrg86pz4sja993dljkw-etc-exim.conf
/nix/store/y5rzkhms3h2jsbbmkicjgip1qa0m2maq-fail2ban-0.9.4/etc/fail2ban/filter.d/exim.conf
/nix/store/z2w9dwybhwizlzcml6g0612b15g3nw8q-etc/etc/exim.conf
/nix/store/zxiw787q71hs8nnw0yqd9m4ykb47l31v-etc-exim.conf.drv
/nix/var/log/nix/drvs/0g/7hasymja4a0k6wvc1hnpi2mlpadil1-etc-exim.conf.drv.bz2
/nix/var/log/nix/drvs/1j/m8jsca38jfa899pp489prfih91pqg0-etc-exim.conf.drv.bz2
/nix/var/log/nix/drvs/ba/j0f69giq69dfyjw05b5amq9cwn56pw-etc-exim.conf.drv.bz2
/nix/var/log/nix/drvs/dh/nb6l5bnkakg0blbv92lmlschh29y2r-etc-exim.conf.drv.bz2
/nix/var/log/nix/drvs/km/anvw1lrp11macxvsg0wwnpspkhqzrh-etc-exim.conf.drv.bz2
/nix/var/log/nix/drvs/wa/qsillqlq2d24sn4xzy2jqiv1734nsl-etc-exim.conf.drv.bz2
/nix/var/log/nix/drvs/zx/iw787q71hs8nnw0yqd9m4ykb47l31v-etc-exim.conf.drv.bz2
```

I'm not surprised it doesn't have access to home, but shouldn't the service be able to list /nix/store files?

There are no error messages for /nix/store:
```
Mar 23 19:48:43 nixos systemd[1]: Started Update Locate Database.
Mar 23 19:48:43 nixos su[4263]: Successful su for nobody by root
Mar 23 19:48:43 nixos su[4263]: pam_unix(su:session): session opened for user nobody by (uid=0)
Mar 23 19:48:43 nixos su[4265]: Successful su for nobody by root
Mar 23 19:48:43 nixos su[4265]: pam_unix(su:session): session opened for user nobody by (uid=0)
Mar 23 19:48:43 nixos su[4267]: Successful su for nobody by root
Mar 23 19:48:43 nixos su[4267]: pam_unix(su:session): session opened for user nobody by (uid=0)
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/var/spool/exim/input’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/var/spool/exim/msglog’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/var/spool/exim/db’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/var/db/sudo’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/var/lib/NetworkManager’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/lost+found’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/root’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/boot’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/run/sudo’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/run/user/1000’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/run/systemd/ask-password-block’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/run/systemd/inaccessible’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/run/nix/remote-stores’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/run/keys’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/etc/NetworkManager/system-connections’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/home/guest’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/home/michal’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/home/lost+found’: Permission denied
```


the ticket is about service failing to write to /var/cache/locatedb, but it works fine on 16.09, so I think it can be closed.

I see two other problems though:
- update-locatedb service not being able to process /nix/store #24249 
- running updatedb on the cli tries to write to /nix/store which is a read-only file system #24250
