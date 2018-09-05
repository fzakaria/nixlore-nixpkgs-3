From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: strongswan depends on GCC
Date: Wed, 05 Sep 2018 14:02:31 +0000
Message-ID: <26159.c418742471@nixpkgs.nixlore.dev>
In-Reply-To: <26159@nixpkgs.nixlore.dev>
References: <26159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26159#issuecomment-418742471
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems OK now.
```
$ nix path-info -rf. strongswan | xargs du -sc | sort -n
...
2616    /nix/store/mdm7f4mka3dqdkvj1nz8gckzzad1hqqq-iptables-1.6.2
3516    /nix/store/10lh4y4japz71ilb0yidzc9s5krhadnw-db-4.8.30
3616    /nix/store/9kr8r78bwk12050ppywfbhg1vrsd6dp8-openssl-1.0.2p
4536    /nix/store/7kg61ssbxfnqws8smp81k87ld1ir9i71-strongswan-5.6.3
5636    /nix/store/zk5zj2307zxaq7dx585yia3dn5k4qlsl-gcc-7.3.0-lib
8496    /nix/store/gj5qw8c2ji9cpa600gf1yxwcf3k89v98-openssl-1.1.0i
10772   /nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29
26428   /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27
84184   total
```
