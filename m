From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb-client depends on gcc at runtime
Date: Wed, 05 Sep 2018 10:27:59 +0000
Message-ID: <19338.c418681047@nixpkgs.nixlore.dev>
In-Reply-To: <19338@nixpkgs.nixlore.dev>
References: <19338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19338#issuecomment-418681047
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed now.
```
$ nix path-info -rf. mariadb.client | xargs du -sc | sort -n
128     /nix/store/bv6znzsv2qkbcwwa251dx7n5dshz3nr3-zlib-1.2.11
732     /nix/store/lgi2vjw1r2q67h8jibwx07snwscf1gcw-mariadb-client-10.2.17
1192    /nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23
3616    /nix/store/9kr8r78bwk12050ppywfbhg1vrsd6dp8-openssl-1.0.2p
5636    /nix/store/zk5zj2307zxaq7dx585yia3dn5k4qlsl-gcc-7.3.0-lib
10780   /nix/store/s2n99784krxl91mfw3cnn9ylbb5fjvkx-ncurses-6.1
26428   /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27
39564   /nix/store/jv5ri2hp7m7714085qai3ysjilmcjngd-mariadb-client-10.2.17-bin
88076   total
```

The client has suspiciously large binaries in bin/ &ndash; possibly due to static linkage or something, but no gcc anymore.
