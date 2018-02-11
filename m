From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compile kernel with retpoline GCC support
Date: Sun, 11 Feb 2018 22:59:15 +0000
Message-ID: <34383.c364798155@nixpkgs.nixlore.dev>
In-Reply-To: <34383@nixpkgs.nixlore.dev>
References: <34383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34383#issuecomment-364798155
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt my system from latest master and `spectre-meltdown-checker` still reports as vulnerable:
```
CVE-2017-5715 [branch target injection] aka 'Spectre Variant 2'
* Mitigated according to the /sys interface:  NO  (kernel confirms your system is vulnerable)
* Mitigation 1
  * Kernel is compiled with IBRS/IBPB support:  NO 
  * Currently enabled features
    * IBRS enabled for Kernel space:  NO 
    * IBRS enabled for User space:  NO 
    * IBPB enabled:  NO 
* Mitigation 2
  * Kernel compiled with retpoline option:  YES 
  * Kernel compiled with a retpoline-aware compiler:  NO  (kernel reports minimal retpoline compilation)
  * Retpoline enabled:  NO 
> STATUS:  VULNERABLE  (Vulnerable: Minimal generic ASM retpoline)
```
Also, gcc6 still seems to be in the kernel closure:
```
nix-store -qR (nix-instantiate -A linuxPackages_latest.kernel) | grep gcc
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/lpfviz52hzvcxpnqnpcskdlnp4s5zhwg-bootstrap-gcc-wrapper.drv
/nix/store/bdwv7d0f21wd2zy1rdwiy01jhwdrvx1b-bootstrap-gcc-wrapper.drv
/nix/store/3cwx0g5ws3grg6s56njhnzz6hb1gf065-bootstrap-gcc-wrapper.drv
/nix/store/vmvkv585yrm51y6clh2lsk7ha4rn8b26-gcc-6.4.0.tar.xz.drv
/nix/store/56z78wrfrfp9s0h3gg5qbpqywx5mwcki-gcc-6.4.0.drv
/nix/store/xi0z1sm3grbsxxp6jik4dmlj68y3dd9k-gcc-wrapper-6.4.0.drv
/nix/store/zknz7g8vxkrmli3v1six4rxjlmyz6j83-gcc-wrapper-6.4.0.drv
/nix/store/blg28s3z496s2gmmi6466i8kysyl007j-gcc-7.3.0.tar.xz.drv
/nix/store/wklrlabfqc1r2fdf5m67x4n3nxak7j93-gcc-7.3.0.drv
/nix/store/f523zrkm0l0pgmxr2s8ih4ssaxnlb1bi-gcc-wrapper-7.3.0.drv
/nix/store/gccwz3nyglhnjgh1gk6ssri2cbbfb67r-libunistring-0.9.8.tar.gz.drv
```
I think this is because of
https://github.com/NixOS/nixpkgs/blob/ae040525d8aa01e81ffd1d1c97c908a6e63c819f/pkgs/os-specific/linux/kernel/generic.nix#L108
