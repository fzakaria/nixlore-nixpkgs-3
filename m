From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find -perm /mode doesn't work on Darwin
Date: Sun, 30 Aug 2015 22:19:47 +0000
Message-ID: <9044.c136208091@nixpkgs.nixlore.dev>
In-Reply-To: <9044@nixpkgs.nixlore.dev>
References: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-136208091
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes the issue is that patch-shebangs.sh depends on the new findutils which isn't available during stage2. I also don't see the findutils being installed during the various stages of the darwin stdenv. It's a bit of a chicken and egg problem since the installation of findutils probably depends on the patch-shebang script.
```
# just bumped the version of gnused
$ nix-env -i gnused
...
<snip>
post-installation fixup
gzipping man pages in /nix/store/x8pgpksr958s0f38rvisd4a5rhlmgr4q-gnused-4.2.3
stripping (with flags -S) in /nix/store/x8pgpksr958s0f38rvisd4a5rhlmgr4q-gnused-4.2.3/bin
patching script interpreter paths in /nix/store/x8pgpksr958s0f38rvisd4a5rhlmgr4q-gnused-4.2.3
find: -perm: /0100: illegal mode string
builder for ‘/nix/store/1lvg7wh5sn49mlvhybnf2w6dahs585l2-gnused-4.2.3.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/x5wldl9cyikkfam14n90j3mz1zvbipp1-stdenv-darwin-boot-2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ci70ld20jmixqirnagk34pxdf7nr6qwy-bash-4.3-p39.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/730ksrpcl6qw39p9jgw8dw4iivg5vm10-bzip2-1.0.6.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ijxjyayxnbxbxnsjj5va2q0qb3m3q80w-clang-wrapper-3.6.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kcs02csvc5vmsg3idfrrinxqz1lym695-coreutils-8.24.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/k07d1zlwa0y728hxyslma2zr1bl45hs9-diffutils-3.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wsx86lh8aarsval7dldv28rzfq6qyrl2-findutils-4.4.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/b72cpkf9i7rk2zpp2hwib5g0qxprn4dq-gawk-4.1.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/d9vcszrpxvhq04147kvv5m87bgvdbw20-gnugrep-2.21.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/c70m5dxlp2f22lxr6ps7rcr4blb3pi60-gnumake-4.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/j6x3rkd32cjd112d5ik3ia2jpqw7vsyj-gnused-4.2.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/3ir5936xlrnmiymbx6181c199k4hkj41-gnutar-1.28.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/7yq5hz3jwm7ppnrd8v14m85hj95x5h6k-gzip-1.6.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1gmnhy003k5cxqh5xnd7k4ggs1rzg5zq-patch-2.7.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/71a3zh5iiyg4qm37ab52jkbxln751rb1-xz-5.2.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hyw5h86xcf586jaj2vx9xs190zrgyhdv-gnused-4.2.3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/hyw5h86xcf586jaj2vx9xs190zrgyhdv-gnused-4.2.3.drv’ failed
```
