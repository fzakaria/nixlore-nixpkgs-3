From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Tue, 23 Apr 2019 14:00:55 +0000
Message-ID: <58606.c485815369@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-485815369
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @Thra11! but I still get an error with your nixpkgs:
```
$ nix build -f . pkgsCross.armv7l-hf-multiplatform.gmp
builder for '/nix/store/4spm87d4bm4s0cwqs78v4is6jd38x444-glibc-2.27-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2; last 10 log lines:
        '-Wl,-(' /build/build/elf/dl-allobjs.os /build/build/libc_pic.a -lgcc '-Wl,-)' -Wl,-Map,/build/build/elf/librtld.mapT
  /nix/store/8xc7n978j2hmq4b87rrdgv21bwjyfggv-armv7l-unknown-linux-gnueabihf-binutils-2.31.1/bin/armv7l-unknown-linux-gnueabihf-ld: skipping incompatible /nix/store/w0jzgdq9rl8nbhwhbr3rwglg7cvsqvnn-armv7l-unknown-linux-gnueabihf-stage-static-gcc-7.4.0/lib/gcc/armv7l-unknown-linux-gnueabihf/7.4.0/libgcc.a when searching for -lgcc
  /nix/store/8xc7n978j2hmq4b87rrdgv21bwjyfggv-armv7l-unknown-linux-gnueabihf-binutils-2.31.1/bin/armv7l-unknown-linux-gnueabihf-ld: cannot find -lgcc
  collect2: error: ld returned 1 exit status
  make[2]: *** [Makefile:438: /build/build/elf/librtld.map] Error 1
  make[2]: *** Waiting for unfinished jobs....
  make[2]: Leaving directory '/build/glibc-2.27/elf'
  make[1]: *** [Makefile:215: elf/subdir_lib] Error 2
  make[1]: Leaving directory '/build/glibc-2.27'
  make: *** [Makefile:9: all] Error 2
```
