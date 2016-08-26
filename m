From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.24 build failure: /bin/sh: bad interpreter: No such file or directory -- missing build-sandbox-paths glibc in the build chroot
Date: Fri, 26 Aug 2016 17:35:40 +0000
Message-ID: <18015.c242800396@nixpkgs.nixlore.dev>
In-Reply-To: <18015@nixpkgs.nixlore.dev>
References: <18015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18015#issuecomment-242800396
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar, more detailed log

```
[deepfire@andromedae:~]$ nix-store --realise -vvvv /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv
locking this thread to CPU 0
starting substituter program ‘/nix/store/qvqsq30r22g2k2wppcdmwc27r1xl64gv-nix-1.11.2/libexec/ni
x/substituters/download-using-manifests.pl’
starting substituter program ‘/nix/store/qvqsq30r22g2k2wppcdmwc27r1xl64gv-nix-1.11.2/libexec/ni
x/substituters/download-from-binary-cache.pl’
these derivations will be built:
  /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv
building ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’
|   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: created
|   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: woken up
|   entered goal loop
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: init
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: loading deriv
ation
|   |   acquiring global GC lock ‘/nix/var/nix/gc.lock’
|   |   acquiring read lock on ‘/nix/var/nix/temproots/12252’
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: have derivati
on
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   substitution of ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’: create
d
|   |   substitution of ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’: woken
up
|   |   substitution of ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’: created
|   |   substitution of ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’: woken u
p
|   |   substitution of ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’: init
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   substitution of ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’: trying
next substituter
|   |   substitution of ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’: trying
next substituter
|   |   substitution of ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’: trying
next substituter
|   |   path ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’ is required, but th
ere is no substituter that can build it
|   |   substitution of ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’: done
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: waitee ‘subst
itution of ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’’ done; 1 left
|   |   substitution of ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’: init
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   substitution of ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’: trying
 next substituter
|   |   substitution of ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’: trying
 next substituter
|   |   substitution of ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’: trying
 next substituter
|   |   path ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’ is required, but t
here is no substituter that can build it
|   |   substitution of ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’: done
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: waitee ‘subst
itution of ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’’ done; 0 left
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: woken up
|   |   substitution of ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’: goal d
estroyed
|   |   substitution of ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’: goal de
stroyed
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: all outputs s
ubstituted (maybe)
|   |   building of ‘/nix/store/bwypxf682g10pj17ddjw0mpl88qlam5p-bootstrap-glibc.drv’: created
|   |   building of ‘/nix/store/bwypxf682g10pj17ddjw0mpl88qlam5p-bootstrap-glibc.drv’: woken up
|   |   building of ‘/nix/store/jkwjgpjzk2x8bsc38vhwvkkz7hd97gkg-bootstrap-tools.drv’: created
|   |   building of ‘/nix/store/jkwjgpjzk2x8bsc38vhwvkkz7hd97gkg-bootstrap-tools.drv’: woken up
|   |   building of ‘/nix/store/n1jf4fhiipbdcds82xb4k7cbrfv8442j-linux-headers-4.4.10.drv’: cre
ated
|   |   building of ‘/nix/store/n1jf4fhiipbdcds82xb4k7cbrfv8442j-linux-headers-4.4.10.drv’: wok
en up
|   |   building of ‘/nix/store/ng11v2xfm747cyinnc5jxpx73nlv24cv-glibc-2.24.tar.gz.drv’: create
d
|   |   building of ‘/nix/store/ng11v2xfm747cyinnc5jxpx73nlv24cv-glibc-2.24.tar.gz.drv’: woken
up
|   |   building of ‘/nix/store/qvcraillyl2dri9c7nr1sjdq407m8p9s-stdenv-linux-boot.drv’: create
d
|   |   building of ‘/nix/store/qvcraillyl2dri9c7nr1sjdq407m8p9s-stdenv-linux-boot.drv’: woken
up
|   |   building of ‘/nix/store/bwypxf682g10pj17ddjw0mpl88qlam5p-bootstrap-glibc.drv’: init
|   |   building of ‘/nix/store/bwypxf682g10pj17ddjw0mpl88qlam5p-bootstrap-glibc.drv’: loading
derivation
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   building of ‘/nix/store/bwypxf682g10pj17ddjw0mpl88qlam5p-bootstrap-glibc.drv’: have der
ivation
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   building of ‘/nix/store/bwypxf682g10pj17ddjw0mpl88qlam5p-bootstrap-glibc.drv’: done
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: waitee ‘build
ing of ‘/nix/store/bwypxf682g10pj17ddjw0mpl88qlam5p-bootstrap-glibc.drv’’ done; 4 left
|   |   building of ‘/nix/store/jkwjgpjzk2x8bsc38vhwvkkz7hd97gkg-bootstrap-tools.drv’: init
|   |   building of ‘/nix/store/jkwjgpjzk2x8bsc38vhwvkkz7hd97gkg-bootstrap-tools.drv’: loading
derivation
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   building of ‘/nix/store/jkwjgpjzk2x8bsc38vhwvkkz7hd97gkg-bootstrap-tools.drv’: have der
ivation
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   building of ‘/nix/store/jkwjgpjzk2x8bsc38vhwvkkz7hd97gkg-bootstrap-tools.drv’: done
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: waitee ‘build
ing of ‘/nix/store/jkwjgpjzk2x8bsc38vhwvkkz7hd97gkg-bootstrap-tools.drv’’ done; 3 left
|   |   building of ‘/nix/store/ng11v2xfm747cyinnc5jxpx73nlv24cv-glibc-2.24.tar.gz.drv’: init
|   |   building of ‘/nix/store/ng11v2xfm747cyinnc5jxpx73nlv24cv-glibc-2.24.tar.gz.drv’: loadin
g derivation
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   building of ‘/nix/store/ng11v2xfm747cyinnc5jxpx73nlv24cv-glibc-2.24.tar.gz.drv’: have d
erivation
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   building of ‘/nix/store/ng11v2xfm747cyinnc5jxpx73nlv24cv-glibc-2.24.tar.gz.drv’: done
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: waitee ‘build
ing of ‘/nix/store/ng11v2xfm747cyinnc5jxpx73nlv24cv-glibc-2.24.tar.gz.drv’’ done; 2 left
|   |   building of ‘/nix/store/n1jf4fhiipbdcds82xb4k7cbrfv8442j-linux-headers-4.4.10.drv’: ini
t
|   |   building of ‘/nix/store/n1jf4fhiipbdcds82xb4k7cbrfv8442j-linux-headers-4.4.10.drv’: loa
ding derivation
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   building of ‘/nix/store/n1jf4fhiipbdcds82xb4k7cbrfv8442j-linux-headers-4.4.10.drv’: hav
e derivation
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   building of ‘/nix/store/n1jf4fhiipbdcds82xb4k7cbrfv8442j-linux-headers-4.4.10.drv’: don
e
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: waitee ‘build
ing of ‘/nix/store/n1jf4fhiipbdcds82xb4k7cbrfv8442j-linux-headers-4.4.10.drv’’ done; 1 left
|   |   building of ‘/nix/store/qvcraillyl2dri9c7nr1sjdq407m8p9s-stdenv-linux-boot.drv’: init
|   |   building of ‘/nix/store/qvcraillyl2dri9c7nr1sjdq407m8p9s-stdenv-linux-boot.drv’: loadin
g derivation
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   building of ‘/nix/store/qvcraillyl2dri9c7nr1sjdq407m8p9s-stdenv-linux-boot.drv’: have d
erivation
|   |   acquiring write lock on ‘/nix/var/nix/temproots/12252’
|   |   downgrading to read lock on ‘/nix/var/nix/temproots/12252’
|   |   building of ‘/nix/store/qvcraillyl2dri9c7nr1sjdq407m8p9s-stdenv-linux-boot.drv’: done
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: waitee ‘build
ing of ‘/nix/store/qvcraillyl2dri9c7nr1sjdq407m8p9s-stdenv-linux-boot.drv’’ done; 0 left
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: woken up
|   |   building of ‘/nix/store/qvcraillyl2dri9c7nr1sjdq407m8p9s-stdenv-linux-boot.drv’: goal d
estroyed
|   |   building of ‘/nix/store/n1jf4fhiipbdcds82xb4k7cbrfv8442j-linux-headers-4.4.10.drv’: goa
l destroyed
|   |   building of ‘/nix/store/ng11v2xfm747cyinnc5jxpx73nlv24cv-glibc-2.24.tar.gz.drv’: goal d
estroyed
|   |   building of ‘/nix/store/jkwjgpjzk2x8bsc38vhwvkkz7hd97gkg-bootstrap-tools.drv’: goal des
troyed
|   |   building of ‘/nix/store/bwypxf682g10pj17ddjw0mpl88qlam5p-bootstrap-glibc.drv’: goal des
troyed
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: all inputs re
alised
|   |   building path ‘/nix/store/lras6zr1hs72yvv1ny04wpj022bxzfvg-glibc-2.24-bin’
|   |   building path ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’
|   |   building path ‘/nix/store/8ic0jwg3p5vcwx52k4781n987hmv0bks-glibc-2.24-dev’
|   |   building path ‘/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24’
|   |   building path ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’
|   |   added input paths ‘/nix/store/0p18wvjfcxq3n9s4bawvglj53iwhmpr9-stdenv-linux-boot’, ‘/ni
x/store/0w35rxr6f0vaxdf1ap10y5n6alqqim7f-multiple-outputs.sh’, ‘/nix/store/29g1iy1lyc1qgg5mjjjl
bjz5z2gzv384-glibc-crypt-blowfish.patch’, ‘/nix/store/4a2p416gjhwriy94wkvwmgsbsdg1ywdz-linux-he
aders-4.4.10’, ‘/nix/store/4z967iacr7q3alm6z2raqlmr9qbzvw5b-separate-debug-info.sh’, ‘/nix/stor
e/5hzb6zwq8xls6ny9pzg8h8rmp0p903y1-strip.sh’, ‘/nix/store/5vbd382jzryfwsa30fmaci5z1x6g4sgj-dont
-use-system-ld-so-cache.patch’, ‘/nix/store/7q32x57fay7j39a20s5xibkn4s9xd1s9-zlib-1.2.8’, ‘/nix
/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh’, ‘/nix/store/9q36zh5k8gbbyrxrmggvhy
ajcvxiqswj-glibc-remove-datetime-from-nscd.patch’, ‘/nix/store/a92kz10cwkpa91k5239inl3fd61zp5dh
-move-lib64.sh’, ‘/nix/store/cc7k5l8k7q0lqsanciz3q4mili9bwxpy-compress-man-pages.sh’, ‘/nix/sto
re/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools’, ‘/nix/store/iwa35vp5b9rg5jlpxplivl2dhy5sp
xza-set-source-date-epoch-to-latest.sh’, ‘/nix/store/lan2w3ab1mvpxj3ppiw2sizh8i7rpz7s-busybox’,
 ‘/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh’, ‘/nix/store/mnglr8rr7nl444h7p50ysy
q8qd0fm1lm-dont-use-system-ld-so-preload.patch’, ‘/nix/store/qqsrh7jkwdywp4hj0wicf2541g9kdy0v-g
libc-2.24.tar.gz’, ‘/nix/store/r0rc2prwi70hgw4jray5a8sd41fhvjm7-rpcgen-path.patch’, ‘/nix/store
/svkayyzppy2ncmax2m4klgqkya61ln83-nix-locale-archive.patch’, ‘/nix/store/swmm8n6zgc74sf3hc7v13i
dnifsqlsyq-bootstrap-gcc-wrapper’, ‘/nix/store/wl89vbkp25zp9xq1pgnvxlbm1cgqyb0q-bootstrap-glibc
’, ‘/nix/store/wqvi45bx8xcqfck3wsq1r9201qya71yf-binutils-2.26.1’, ‘/nix/store/xfgjfjcq34fwfbfi1
idp2nh81kpigch7-patch-shebangs.sh’, ‘/nix/store/z82dl6ialp166drqihzkz67nkl6w3l16-move-sbin.sh’,
 ‘/nix/store/za0pg7fmysrcwrqcal26fnmzw6vycgdn-fix_path_attribute_in_getconf.patch’
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: woken up
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: trying to bui
ld
|   |   locking path ‘/nix/store/8ic0jwg3p5vcwx52k4781n987hmv0bks-glibc-2.24-dev’
|   |   lock acquired on ‘/nix/store/8ic0jwg3p5vcwx52k4781n987hmv0bks-glibc-2.24-dev.lock’
|   |   locking path ‘/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24’
|   |   lock acquired on ‘/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24.lock’
|   |   locking path ‘/nix/store/lras6zr1hs72yvv1ny04wpj022bxzfvg-glibc-2.24-bin’
|   |   lock acquired on ‘/nix/store/lras6zr1hs72yvv1ny04wpj022bxzfvg-glibc-2.24-bin.lock’
|   |   locking path ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’
|   |   lock acquired on ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static.lock’
|   |   locking path ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’
|   |   lock acquired on ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug.lock’
|   |   building path(s) ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’, ‘/nix
/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’
|   |   |   found build user ‘nixbld1’
|   |   |   found build user ‘nixbld10’
|   |   |   found build user ‘nixbld2’
|   |   |   found build user ‘nixbld3’
|   |   |   found build user ‘nixbld4’
|   |   |   found build user ‘nixbld5’
|   |   |   found build user ‘nixbld6’
|   |   |   found build user ‘nixbld7’
|   |   |   found build user ‘nixbld8’
|   |   |   found build user ‘nixbld9’
|   |   |   trying user ‘nixbld1’
|   |   |   killing all processes running under uid ‘30001’
|   |   |   setting up chroot environment in ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc
-2.24.drv.chroot’
|   |   |   executing builder ‘/nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/
bash’
|   |   |   bind mounting ‘/nix/store/a2li4sl9pxh9aflqia2gp7w88ayvjwci-bash-4.3-p42/bin/bash’ t
o ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/bin/sh’
|   |   |   bind mounting ‘/dev/full’ to ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.2
4.drv.chroot/dev/full’
|   |   |   bind mounting ‘/dev/kvm’ to ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24
.drv.chroot/dev/kvm’
|   |   |   bind mounting ‘/dev/null’ to ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.2
4.drv.chroot/dev/null’
|   |   |   bind mounting ‘/dev/random’ to ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2
.24.drv.chroot/dev/random’
|   |   |   bind mounting ‘/dev/tty’ to ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24
.drv.chroot/dev/tty’
|   |   |   bind mounting ‘/dev/urandom’ to ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-
2.24.drv.chroot/dev/urandom’
|   |   |   bind mounting ‘/dev/zero’ to ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.2
4.drv.chroot/dev/zero’
|   |   |   bind mounting ‘/nix/store/0p18wvjfcxq3n9s4bawvglj53iwhmpr9-stdenv-linux-boot’ to ‘/
nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/0p18wvjfcxq3n9s4bawv
glj53iwhmpr9-stdenv-linux-boot’
|   |   |   bind mounting ‘/nix/store/4a2p416gjhwriy94wkvwmgsbsdg1ywdz-linux-headers-4.4.10’ to
 ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/4a2p416gjhwriy94w
kvwmgsbsdg1ywdz-linux-headers-4.4.10’
|   |   |   bind mounting ‘/nix/store/7q32x57fay7j39a20s5xibkn4s9xd1s9-zlib-1.2.8’ to ‘/nix/sto
re/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/7q32x57fay7j39a20s5xibkn4s9
xd1s9-zlib-1.2.8’
|   |   |   bind mounting ‘/nix/store/a2li4sl9pxh9aflqia2gp7w88ayvjwci-bash-4.3-p42’ to ‘/nix/s
tore/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/a2li4sl9pxh9aflqia2gp7w88
ayvjwci-bash-4.3-p42’
|   |   |   bind mounting ‘/nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools’ to ‘/ni
x/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/d1prcspbh2qsviipvnaxiz
cj8l3g7fpw-bootstrap-tools’
|   |   |   bind mounting ‘/nix/store/swmm8n6zgc74sf3hc7v13idnifsqlsyq-bootstrap-gcc-wrapper’ t
o ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/swmm8n6zgc74sf3h
c7v13idnifsqlsyq-bootstrap-gcc-wrapper’
|   |   |   bind mounting ‘/nix/store/wl89vbkp25zp9xq1pgnvxlbm1cgqyb0q-bootstrap-glibc’ to ‘/ni
x/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/wl89vbkp25zp9xq1pgnvxl
bm1cgqyb0q-bootstrap-glibc’
|   |   |   bind mounting ‘/nix/store/wqvi45bx8xcqfck3wsq1r9201qya71yf-binutils-2.26.1’ to ‘/ni
x/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/wqvi45bx8xcqfck3wsq1r9
201qya71yf-binutils-2.26.1’
|   |   |   bind mounting ‘/tmp/nix-build-glibc-2.24.drv-3’ to ‘/nix/store/1yzzfs5fpyjgakvxxndw
indgwrdq7lzc-glibc-2.24.drv.chroot/tmp/nix-build-glibc-2.24.drv-0’
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 21 bytes
unpacking sources
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 4 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 87 bytes
unpacking source archive /nix/store/qqsrh7jkwdywp4hj0wicf2541g9kdy0v-glibc-2.24.tar.gz
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 3 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 26 bytes
source root is glibc-2.24
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 87 bytes
setting SOURCE_DATE_EPOCH to timestamp 1470103296 of file glibc-2.24/wctype/wctype_l.c
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 3 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 20 bytes
patching sources
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 81 bytes
applying patch /nix/store/r0rc2prwi70hgw4jray5a8sd41fhvjm7-rpcgen-path.patch
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 32 bytes
patching file sunrpc/rpc_main.c
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 3 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 88 bytes
applying patch /nix/store/svkayyzppy2ncmax2m4klgqkya61ln83-nix-locale-archive.patch
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 35 bytes
patching file locale/loadarchive.c
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 42 bytes
Hunk #1 succeeded at 124 (offset 1 line).
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 42 bytes
Hunk #2 succeeded at 222 (offset 1 line).
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 43 bytes
Hunk #3 succeeded at 417 (offset 5 lines).
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 39 bytes
patching file locale/programs/locale.c
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 43 bytes
Hunk #1 succeeded at 635 (offset 7 lines).
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 43 bytes
Hunk #2 succeeded at 662 (offset 7 lines).
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 43 bytes
patching file locale/programs/locarchive.c
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 44 bytes
Hunk #1 succeeded at 553 (offset 44 lines).
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 56 bytes
Hunk #2 succeeded at 592 with fuzz 1 (offset 50 lines).
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 3 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 4 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 93 bytes
applying patch /nix/store/5vbd382jzryfwsa30fmaci5z1x6g4sgj-dont-use-system-ld-so-cache.patch
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 29 bytes
patching file elf/ldconfig.c
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 41 bytes
Hunk #1 succeeded at 51 (offset 1 line).
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 27 bytes
patching file elf/Makefile
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 56 bytes
Hunk #1 succeeded at 470 with fuzz 1 (offset 55 lines).
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 41 bytes
patching file sysdeps/generic/dl-cache.h
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 3 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 4 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 95 bytes
applying patch /nix/store/mnglr8rr7nl444h7p50ysyq8qd0fm1lm-dont-use-system-ld-so-preload.patch
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 25 bytes
patching file elf/rtld.c
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 45 bytes
Hunk #1 succeeded at 1509 (offset -4 lines).
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 3 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 4 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 86 bytes
applying patch /nix/store/29g1iy1lyc1qgg5mjjjlbjz5z2gzv384-glibc-crypt-blowfish.patch
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 37 bytes
patching file crypt/crypt_blowfish.c
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 34 bytes
patching file crypt/crypt-entry.c
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 44 bytes
Hunk #1 succeeded at 51 (offset -10 lines).
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 89 bytes
Hunk #2 succeeded at 65 (offset -10 lines).
Hunk #3 succeeded at 106 (offset -12 lines).
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 29 bytes
patching file crypt/Makefile
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 42 bytes
Hunk #1 succeeded at 28 (offset 2 lines).
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 3 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 4 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 95 bytes
applying patch /nix/store/za0pg7fmysrcwrqcal26fnmzw6vycgdn-fix_path_attribute_in_getconf.patch
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 37 bytes
patching file sysdeps/unix/confstr.h
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 3 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 31 bytes
patching file nscd/nscd_stat.c
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 3 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 3 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 12 bytes
configuring
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 1008 byt
es
configure flags: --disable-static --prefix=/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.
24         --bindir=/nix/store/lras6zr1hs72yvv1ny04wpj022bxzfvg-glibc-2.24-bin/bin --sbindir=/n
ix/store/lras6zr1hs72yvv1ny04wpj022bxzfvg-glibc-2.24-bin/sbin         --includedir=/nix/store/8
ic0jwg3p5vcwx52k4781n987hmv0bks-glibc-2.24-dev/include --oldincludedir=/nix/store/8ic0jwg3p5vcw
x52k4781n987hmv0bks-glibc-2.24-dev/include         --mandir=/nix/store/lras6zr1hs72yvv1ny04wpj0
22bxzfvg-glibc-2.24-bin/share/man --infodir=/nix/store/lras6zr1hs72yvv1ny04wpj022bxzfvg-glibc-2
.24-bin/share/info         --docdir=/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24/shar
e/doc/glibc         --libdir=/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24/lib --libex
ecdir=/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24/libexec         --localedir=/nix/s
tore/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24/share/locale         -C --enable-add-ons --ena
ble-obsolete-rpc --sysconfdir=/etc libc_cv_ssp=no --with-h|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 122 byte
s
eaders=/nix/store/4a2p416gjhwriy94wkvwmgsbsdg1ywdz-linux-headers-4.4.10/include --disable-profi
le --enable-kernel=2.6.32
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 184 byte
s
/nix/store/0p18wvjfcxq3n9s4bawvglj53iwhmpr9-stdenv-linux-boot/setup: /tmp/nix-build-glibc-2.24.
drv-0/build/../glibc-2.24/configure: /bin/sh: bad interpreter: No such file or directory
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: read 3 bytes
|   |   waiting for children
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: got EOF
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: woken up
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: build done
|   |   builder process for ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’ finish
ed
|   |   killing all processes running under uid ‘30001’
|   |   note: keeping build directory ‘/tmp/nix-build-glibc-2.24.drv-3’
|   |   builder for ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’ failed with ex
it code 126
|   |   lock released on ‘/nix/store/8ic0jwg3p5vcwx52k4781n987hmv0bks-glibc-2.24-dev.lock’
|   |   lock released on ‘/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24.lock’
|   |   lock released on ‘/nix/store/lras6zr1hs72yvv1ny04wpj022bxzfvg-glibc-2.24-bin.lock’
|   |   lock released on ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static.lock’
|   |   lock released on ‘/nix/store/vh1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug.lock’
|   |   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: done
|   recursively deleting path ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroo
t’
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/tmp
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/tmp/nix-build-glibc-2
.24.drv-0
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/etc
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/etc/passwd
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/etc/group
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/etc/hosts
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/0w35rxr6f0v
axdf1ap10y5n6alqqim7f-multiple-outputs.sh
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/29g1iy1lyc1
qgg5mjjjlbjz5z2gzv384-glibc-crypt-blowfish.patch
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/4z967iacr7q
3alm6z2raqlmr9qbzvw5b-separate-debug-info.sh
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/5hzb6zwq8xl
s6ny9pzg8h8rmp0p903y1-strip.sh
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/5vbd382jzry
fwsa30fmaci5z1x6g4sgj-dont-use-system-ld-so-cache.patch
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/9krlzvny65g
dc8s7kpb6lkx8cd02c25b-default-builder.sh
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/9q36zh5k8gb
byrxrmggvhyajcvxiqswj-glibc-remove-datetime-from-nscd.patch
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/a92kz10cwkp
a91k5239inl3fd61zp5dh-move-lib64.sh
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/cc7k5l8k7q0
lqsanciz3q4mili9bwxpy-compress-man-pages.sh
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/iwa35vp5b9r
g5jlpxplivl2dhy5spxza-set-source-date-epoch-to-latest.sh
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/lan2w3ab1mv
pxj3ppiw2sizh8i7rpz7s-busybox
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/mnglr8rr7nl444h7p50ysyq8qd0fm1lm-dont-use-system-ld-so-preload.patch
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/qqsrh7jkwdywp4hj0wicf2541g9kdy0v-glibc-2.24.tar.gz
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/r0rc2prwi70hgw4jray5a8sd41fhvjm7-rpcgen-path.patch
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/svkayyzppy2ncmax2m4klgqkya61ln83-nix-locale-archive.patch
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/xfgjfjcq34fwfbfi1idp2nh81kpigch7-patch-shebangs.sh
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/z82dl6ialp166drqihzkz67nkl6w3l16-move-sbin.sh
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/za0pg7fmysrcwrqcal26fnmzw6vycgdn-fix_path_attribute_in_getconf.patch
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/0p18wvjfcxq3n9s4bawvglj53iwhmpr9-stdenv-linux-boot
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/4a2p416gjhwriy94wkvwmgsbsdg1ywdz-linux-headers-4.4.10
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/7q32x57fay7j39a20s5xibkn4s9xd1s9-zlib-1.2.8
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/a2li4sl9pxh9aflqia2gp7w88ayvjwci-bash-4.3-p42
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/swmm8n6zgc74sf3hc7v13idnifsqlsyq-bootstrap-gcc-wrapper
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/wl89vbkp25zp9xq1pgnvxlbm1cgqyb0q-bootstrap-glibc
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/wqvi45bx8xcqfck3wsq1r9201qya71yf-binutils-2.26.1
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/shm
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/pts
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/fd
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/stdin
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/stdout
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/stderr
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/full
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/kvm
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/null
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/random
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/tty
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/urandom
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/zero
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/dev/ptmx
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/bin
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/bin/sh
|   |   /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/proc
|   building of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’: goal destroyed
error: build of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’ failed
```
