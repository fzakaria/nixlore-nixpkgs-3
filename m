From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild ignores --no-build-output
Date: Sun, 14 Feb 2016 08:21:17 +0000
Message-ID: <12990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12990
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context:  latest `closure-size`.

```
[root@andromedae:/home/deepfire]# nixos-rebuild switch -I nixpkgs=/home/deepfire/src/nixpkgs --max-jobs 8 --cores 8 --no-build-output
building Nix...
these derivations will be built:
  /nix/store/shp8lv2vb7k8yng89ibmlh84hk7kc0c9-nix-1.11.2.drv
building path(s) ‘/nix/store/0gm2k6gvkif1k9981wl133y9a7s8jl6w-nix-1.11.2-debug’, ‘/nix/store/f9hpc9p5h51f7jds09sqk7b9n9qwpqci-nix-1.11.2-doc’, ‘/nix/store/k7rni5cnhk277v59pa98an0vayvkpvpb-nix-1.11.2’
unpacking sources
unpacking source archive /nix/store/q6vlkx3klh6l94ygjbzx1mclgjpp3b55-nix-1.11.2.tar.xz
source root is nix-1.11.2
setting SOURCE_DATE_EPOCH to timestamp 1455181974 of file nix-1.11.2/perl/lib/Nix/Store.cc
patching sources
configuring
configure flags: --prefix=/nix/store/k7rni5cnhk277v59pa98an0vayvkpvpb-nix-1.11.2         --bindir=/nix/store/k7rni5cnhk277v59pa98an0vayvkpvpb-nix-1.11.2/bin --sbindir=/nix/store/k7rni5cnhk277v59pa98an0vayvkpvpb-nix-1.11.2/sbin         --includedir=/nix/store/k7rni5cnhk277v59pa98an0vayvkpvpb-nix-1.11.2/include --oldincludedir=/nix/store/k7rni5cnhk277v59pa98an0vayvkpvpb-nix-1.11.2/include         --mandir=/nix/store/f9hpc9p5h51f7jds09sqk7b9n9qwpqci-nix-1.11.2-doc/share/man --infodir=/nix/store/f9hpc9p5h51f7jds09sqk7b9n9qwpqci-nix-1.11.2-doc/share/info         --docdir=/nix/store/f9hpc9p5h51f7jds09sqk7b9n9qwpqci-nix-1.11.2-doc/share/doc         --libdir=/nix/store/k7rni5cnhk277v59pa98an0vayvkpvpb-nix-1.11.2/lib --libexecdir=/nix/store/k7rni5cnhk277v59pa98an0vayvkpvpb-nix-1.11.2/libexec         --localedir=/nix/store/k7rni5cnhk277v59pa98an0vayvkpvpb-nix-1.11.2/share/locale         --with-store-dir=/nix/store --localstatedir=/nix/var --sysconfdir=/etc
--with-dbi=/nix/store/cvwhysk6kgj6igprn8bsm0avcdr21rlf-perl-DBI-1.634/lib/perl5/site_perl
--with-dbd-sqlite=/nix/store/rswhjc0yc9bgn6pmqww2hlnqax6scvn1-perl-DBD-SQLite-1.48/lib/perl5/site_perl
--with-www-curl=/nix/store/74v4vxr58qmvxnl5ngpqhppsabi6gi5b-perl-WWW-Curl-4.17/lib/perl5/site_perl
--disable-init-state
--enable-gc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12990
