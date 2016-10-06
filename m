From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pythonFull vs. python distinction causes (me) a lot of pain
Date: Thu, 06 Oct 2016 12:00:40 +0000
Message-ID: <19255.c251941739@nixpkgs.nixlore.dev>
In-Reply-To: <19255@nixpkgs.nixlore.dev>
References: <19255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19255#issuecomment-251941739
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to back @edolstra words:

Python 3 is built with all modules:

```
$ du -shc $(nix-store -qR $(nix-build -A python3))
22M     /nix/store/jm1n87rp8vr90j9ahcrfzr57nc2r8vgf-glibc-2.24
576K    /nix/store/1ina447a9m6b4h53l7rjh4hbdnk4rsi5-gdbm-1.12
32K     /nix/store/9z7phjyp9qjk0hnbl1bzwxvnwgrjsw5v-libXau-1.0.8
40K     /nix/store/pk7kb4lz8albgx1i723id6xpn1061ppf-libXdmcp-1.1.2
1.6M    /nix/store/29ni6dkyc46z73cla82431pg8pran369-libxcb-1.12
952K    /nix/store/29q2gn7qdf5wwd4lrllh53gqjg0gfx3l-sqlite-3.14.1
84K     /nix/store/2rhp2bz6k3p1v5iia6myjlfzakignkky-bzip2-1.0.6.0.1
828K    /nix/store/migghb7advw9a6hxi3vhyw2kyyxlyihx-bash-4.3-p46
7.2M    /nix/store/4f8h76kqrak8rlxnbxfsrhwybhcmb5m8-tcl-8.6.6
12M     /nix/store/4qc6mqycx15syj9zqgk7ibimrg4yh09x-ncurses-6.0
104K    /nix/store/wz7l2zqdsa78jxnzkigv5gy2c7hxnbxh-zlib-1.2.8
256K    /nix/store/r8s92n0xdkry2s8a4jglr3l2mfsydh5n-libpng-apng-1.6.23
880K    /nix/store/6zw5zxss5mmfdhyi686wfay9a613jk46-freetype-2.6.5
196K    /nix/store/pl19g0g47kkgvy0ck6xnkw6h5ilyvbgp-expat-2.2.0
740K    /nix/store/wph1j0wcrkkwrm778vc97qbl1fhy3n6i-dejavu-fonts-2.37-minimal
300K    /nix/store/fm282pmyyy4hqygidad6k0ra4545yrhd-fontconfig-2.11.1-lib
3.2M    /nix/store/g304iqfg2bdwwdgfq0xznr7fbfwhhsfq-libX11-1.6.3
60K     /nix/store/h8rfy5l5rwlzbkwiqzjn1wz0yh89i03l-libXrender-0.9.9
120K    /nix/store/i8lmlx73d8ygk4s6ahjj02ahh6440yzq-libXft-2.3.2
3.4M    /nix/store/64w64hli0f23vlg3r7kv1dy2hkpysc6a-tk-8.6.6
100K    /nix/store/6sp63j6m6vyspqm2d7zw15ipiym70kzc-attr-2.4.47
344K    /nix/store/8jwqlpyxp5c2rl5g7yspdfbh58dsciwx-xz-5.2.2
140K    /nix/store/ci7bn61pfds1y1ijkf3c85il0jdp87ar-acl-2.2.52
11M     /nix/store/8rn45r9ndfq5h7mx58r35p2szky5ja6n-coreutils-8.25
3.4M    /nix/store/clp627rkaqz8pn0h658vmsx32j5s3srq-openssl-1.0.2j
400K    /nix/store/hrj2ic7v3dmd947arxr52wn9a5g1kxv5-readline-6.3p08
72M     /nix/store/fkpz8hm6zpmkgxpk20pn1pf3kgkials8-python3-3.5.2
141M    total (EDIT: totals added by vcunat)
```

Python 2 is built as minimal and with all modules:

```
$ du -shc $(nix-store -qR $(nix-build -A python2))
22M     /nix/store/jm1n87rp8vr90j9ahcrfzr57nc2r8vgf-glibc-2.24
84K     /nix/store/2rhp2bz6k3p1v5iia6myjlfzakignkky-bzip2-1.0.6.0.1
100K    /nix/store/6sp63j6m6vyspqm2d7zw15ipiym70kzc-attr-2.4.47
140K    /nix/store/ci7bn61pfds1y1ijkf3c85il0jdp87ar-acl-2.2.52
11M     /nix/store/8rn45r9ndfq5h7mx58r35p2szky5ja6n-coreutils-8.25
3.4M    /nix/store/clp627rkaqz8pn0h658vmsx32j5s3srq-openssl-1.0.2j
828K    /nix/store/migghb7advw9a6hxi3vhyw2kyyxlyihx-bash-4.3-p46
104K    /nix/store/wz7l2zqdsa78jxnzkigv5gy2c7hxnbxh-zlib-1.2.8
50M     /nix/store/ignn33dyacf5vm5hsmwiaj617226x1js-python-2.7.12
88M     total

$ du -sh $(nix-store -qR $(nix-build -A python2Full))
22M     /nix/store/jm1n87rp8vr90j9ahcrfzr57nc2r8vgf-glibc-2.24
576K    /nix/store/1ina447a9m6b4h53l7rjh4hbdnk4rsi5-gdbm-1.12
32K     /nix/store/9z7phjyp9qjk0hnbl1bzwxvnwgrjsw5v-libXau-1.0.8
40K     /nix/store/pk7kb4lz8albgx1i723id6xpn1061ppf-libXdmcp-1.1.2
1.6M    /nix/store/29ni6dkyc46z73cla82431pg8pran369-libxcb-1.12
952K    /nix/store/29q2gn7qdf5wwd4lrllh53gqjg0gfx3l-sqlite-3.14.1
84K     /nix/store/2rhp2bz6k3p1v5iia6myjlfzakignkky-bzip2-1.0.6.0.1
828K    /nix/store/migghb7advw9a6hxi3vhyw2kyyxlyihx-bash-4.3-p46
7.2M    /nix/store/4f8h76kqrak8rlxnbxfsrhwybhcmb5m8-tcl-8.6.6
12M     /nix/store/4qc6mqycx15syj9zqgk7ibimrg4yh09x-ncurses-6.0
104K    /nix/store/wz7l2zqdsa78jxnzkigv5gy2c7hxnbxh-zlib-1.2.8
256K    /nix/store/r8s92n0xdkry2s8a4jglr3l2mfsydh5n-libpng-apng-1.6.23
880K    /nix/store/6zw5zxss5mmfdhyi686wfay9a613jk46-freetype-2.6.5
196K    /nix/store/pl19g0g47kkgvy0ck6xnkw6h5ilyvbgp-expat-2.2.0
740K    /nix/store/wph1j0wcrkkwrm778vc97qbl1fhy3n6i-dejavu-fonts-2.37-minimal
300K    /nix/store/fm282pmyyy4hqygidad6k0ra4545yrhd-fontconfig-2.11.1-lib
3.2M    /nix/store/g304iqfg2bdwwdgfq0xznr7fbfwhhsfq-libX11-1.6.3
60K     /nix/store/h8rfy5l5rwlzbkwiqzjn1wz0yh89i03l-libXrender-0.9.9
120K    /nix/store/i8lmlx73d8ygk4s6ahjj02ahh6440yzq-libXft-2.3.2
3.4M    /nix/store/64w64hli0f23vlg3r7kv1dy2hkpysc6a-tk-8.6.6
100K    /nix/store/6sp63j6m6vyspqm2d7zw15ipiym70kzc-attr-2.4.47
140K    /nix/store/ci7bn61pfds1y1ijkf3c85il0jdp87ar-acl-2.2.52
11M     /nix/store/8rn45r9ndfq5h7mx58r35p2szky5ja6n-coreutils-8.25
3.4M    /nix/store/clp627rkaqz8pn0h658vmsx32j5s3srq-openssl-1.0.2j
4.8M    /nix/store/djd2r4cnbcx4vfbj1qalg85vjbcslwxv-gcc-5.4.0-lib
400K    /nix/store/hrj2ic7v3dmd947arxr52wn9a5g1kxv5-readline-6.3p08
4.4M    /nix/store/xx3hf2xba978ip6vk4za03k0jcg5k8gf-db-5.3.28
51M     /nix/store/na5cnb9l0n7q0zi8gzaha7blih7cdxjh-python-2.7.12
128M    total
```

Where TCL+X11 is ~12MB and ncurses is 12MB.
