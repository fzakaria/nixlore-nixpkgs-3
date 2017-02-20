From: "ilyaigpetrov" <ilyaigpetrov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Mon, 20 Feb 2017 14:04:11 +0000
Message-ID: <5829.c281087262@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-281087262
X-GitHub-Login: ilyaigpetrov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I tried (attempt to compile iso with rsyslog):

1. `netconsoe` -- doesn't work, it is just ignored
2. `git clone --depth 1 -b release-17.09 --single-branch https://github.com/NixOS/nixpkgs.git` of [r17.09](https://github.com/NixOS/nixpkgs/tree/release-17.09)
3. Edited `nixpkgs/nixos/modules/services/logging/rsyslogd.nix` according to [unix89229](http://unix.stackexchange.com/a/89229)
4. Added `environment.systemPackages = [ ...bla... pkgs.rsyslog ];` to `nixpkgs/nixos/modules/installer/cd-dvd/iso-image.nix` ([~~better?~~](https://nixos.org/nixos/manual/index.html#sec-building-cd))
3. Downloaded and `dd`ed minimal iso of 16.09 to 16GB usb
4. Booted in BIOS mode (not UEFI) nixos minimal iso
5. Minimal ISO has too little size of tmpfs ([curl (23) error](https://github.com/NixOS/nix/issues/628)) for building NixOS, so:  
`mount -o remount,size=16g /nix/.rw-store`
6. Start building:
```bash
cd nixpkgs
export NIXPKGS=`pwd`
export NIX_PATH=$NIXPKGS
nix-build -A iso_minimal.x86_64-linux $NIXPKGS/nixos/release.nix
```
7. It downloads archives. nix/store is 2.5g:
```sh-session
[root@nixos:/foo/nixpkgs]# df -h
Filesystem      Size  Used Avail Use% Mounted on
devtmpfs        151M     0  151M   0% /dev
tmpfs           1.5G     0  1.5G   0% /dev/shm
tmpfs           753M  4.3M  749M   1% /run
tmpfs            16G  217M   16G   2% /
/dev/root        15G  711M   15G   5% /iso
/dev/loop0      684M  684M     0 100% /nix/.ro-store
tmpfs            16G  1.7G   15G  11% /nix/.rw-store
unionfs          17G  2.4G   15G  15% /nix/store
tmpfs           1.5G     0  1.5G   0% /sys/fs/cgroup
tmpfs           301M  4.0K  301M   1% /run/user/0
/dev/sda4        98G   13G   85G  13% /mnt
```
8. Perl starts building and fails with error:
```sh-session
# Copypasted from 16.09 (tag), not release-16.09, but I checked both -- both fail.
gzipping man pages in /nix/store/s0wng1rn5pnddrigjjqszxc5bip4j46i-perl-5.22.2-devdoc
invalid ownership on file ‘/nix/store/qj1p9cdc9h4fhcz75qvk49azzq3gx4y0-perl-5.22.2/bin/perlbug’
cannot build derivation ‘/nix/store/fa3aq45swqqfy8zi3gmpxnzdzji7w0hl-bison-3.0.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ddsgnsq8d88mimgd70fwf4jl2irhnd73-coreutils-8.25.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0bcg71vhqhbq0vif5n8r93va64l8i3bl-gcc-5.4.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/sncl9d5v8sc5djgmpr8h7mhydz0nkyrh-gnugrep-2.25.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/53yh4wyxak4sg2j332zz4fghsg75nsn3-linux-headers-4.4.10.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/0djw49xzsqz9a78wl1girvx0vfmcymmm-zlib-1.2.8-static’, ‘/nix/store/2mrgjcvnmy1ha159dj1kpkq3dsxnd3pn-zlib-1.2.8’, ‘/nix/store/gxiaswl0bqnkwi8zjw56bc6k7fdh27p9-zlib-1.2.8-d
ev’
cannot build derivation ‘/nix/store/89ck7bahzlpvh8gv5vw79h7lc0d5ym08-bash-4.3-p46.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/sxfhzzdzxzx5f5w6w1ap41ibxl7vd90i-binutils-2.27.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/v4992m7w9vl2xhbg1ppbvxj9yhrniyy0-gcc-wrapper-5.4.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/9bpv45fh9i81zdgv65rv9yanhwdh5a2s-glibc-2.24.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/y305ppd5vrg2ij15cawy15fqca952czi-kmod-blacklist-3ubuntu1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dq686ia2vdziripk7vv299c125j3s4z5-lvm2-2.02.140.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/h5x35kjs05wpk69aaivn8dgsiwwys894-nixos-system-nixos-16.09beta-33749.gfedcba.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jg600k05h91n26b7k6paz16rwrb5z5an-perl-5.22.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/68qb6k9ns9dj5q99vczyrzkipv9zb61r-sharutils-4.11.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ljrm56h1sb6m9m7rqv84yv60x10byjl0-spl-kernel-0.6.5.8-4.4.23.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0sk8c3s57bdj4y9n9a5f7zng7fbhx1zj-stdenv.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/lwh6b1dk729maxi00xjclmha1gcwp2qa-stdenv.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/r37wlc8f4cibbpv9q6hl96vby4pdvq84-systemd-231.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6fkshyj9dxxs9jq3gn12p8jhiwzk7b9a-zfs-kernel-0.6.5.8-4.4.23.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/94xqk0qh6b6kxbhd5hizw4rr5jpdfbn4-nixos-minimal-16.09beta-33749.gfedcba-x86_64-linux.iso.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/94xqk0qh6b6kxbhd5hizw4rr5jpdfbn4-nixos-minimal-16.09beta-33749.gfedcba-x86_64-linux.iso.drv’ failed
``` 
I have little time for resolving this error now, so I just dump it here.  
Any solutions are welcomed.

__UPD__:
I was trying to compile iso from a nixos booted from usb. Later I figured out that you don't need nixos for this, but you just need a nix package manager, which you may install on your system by following https://nixos.org/nix/download.html
