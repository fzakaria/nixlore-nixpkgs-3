From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Downgrade glibc in FHS user environment
Date: Sun, 28 May 2017 11:59:18 +0000
Message-ID: <26167.c304509344@nixpkgs.nixlore.dev>
In-Reply-To: <26167@nixpkgs.nixlore.dev>
References: <26167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26167#issuecomment-304509344
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It causes collisions in the store:
```
collision between `/nix/store/ncvznvhzbf226s5lqpv2a0345ba5f5hy-gcc-5.4.0-lib/lib64/libgcc_s.so.1' and `/nix/store/j9cmbxgfzm949wid3xxy8307z8qzfb7y-glibc-multi-2.25/lib64/libgcc_s.so.1'
collision between `/nix/store/ncvznvhzbf226s5lqpv2a0345ba5f5hy-gcc-5.4.0-lib/lib64/libgcc_s.so' and `/nix/store/j9cmbxgfzm949wid3xxy8307z8qzfb7y-glibc-multi-2.25/lib64/libgcc_s.so'
collision between `/nix/store/ncvznvhzbf226s5lqpv2a0345ba5f5hy-gcc-5.4.0-lib/lib/libgcc_s.so.1' and `/nix/store/j9cmbxgfzm949wid3xxy8307z8qzfb7y-glibc-multi-2.25/lib/libgcc_s.so.1'
collision between `/nix/store/ncvznvhzbf226s5lqpv2a0345ba5f5hy-gcc-5.4.0-lib/lib/libgcc_s.so' and `/nix/store/j9cmbxgfzm949wid3xxy8307z8qzfb7y-glibc-multi-2.25/lib/libgcc_s.so'
collision between `/nix/store/si9s0j5cv7vnwy9wggrx4f4n286lhkmp-shadow-4.4/etc/pam.d' and `/nix/store/6cxcanndk2gwczg0brdp3fw9j7x5nrry-game-chrootenv-etc/etc/pam.d'
collision between `/nix/store/si9s0j5cv7vnwy9wggrx4f4n286lhkmp-shadow-4.4/etc/login.defs' and `/nix/store/6cxcanndk2gwczg0brdp3fw9j7x5nrry-game-chrootenv-etc/etc/login.defs'
collision between `/nix/store/1jqcpc9z2adzy87bjfih73ap73b2df5g-fontconfig-2.12.1/etc/fonts' and `/nix/store/6cxcanndk2gwczg0brdp3fw9j7x5nrry-game-chrootenv-etc/etc/fonts'
collision between `/nix/store/3j2sqx5dmi5gpxz4m3k92r6g6xpir6al-systemd-232/etc/pam.d' and `/nix/store/6cxcanndk2gwczg0brdp3fw9j7x5nrry-game-chrootenv-etc/etc/pam.d'
```
and running the environment in nix-shell gives this error
```
bash: error while loading shared libraries: __vdso_time: invalid mode for dlopen(): Invalid argument
```
