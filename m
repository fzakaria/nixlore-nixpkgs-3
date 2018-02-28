From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 5.4.17 -> 6.0.37
Date: Wed, 28 Feb 2018 18:29:06 +0000
Message-ID: <35975.c369335784@nixpkgs.nixlore.dev>
In-Reply-To: <35975@nixpkgs.nixlore.dev>
References: <35975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35975#issuecomment-369335784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35975&attempt_id=b0948f54-5737-40f2-9719-146f54d34c92)

Partial log (click to expand)
```
gcc -std=gnu99 -DUNIX -Dlinux -DALSA -D_FILE_OFFSET_BITS=64 `pkg-config --cflags gtk+-2.0` -Werror=missing-prototypes -Werror=implicit -Wreturn-type -Wunused -Wunused-parameter -Wuninitialized -O1 -g1 -pthread   -c -o gsl_rng__uni32.o gsl_rng__uni32.c
gsl_rng__uni32.c:108:32: warning: 'MDIG' defined but not used [-Wunused-const-variable=]
 static const unsigned long int MDIG = 32;       /* Machine digits in int */
                                ^~~~
gcc -std=gnu99 -DUNIX -Dlinux -DALSA -D_FILE_OFFSET_BITS=64 `pkg-config --cflags gtk+-2.0` -Werror=missing-prototypes -Werror=implicit -Wreturn-type -Wunused -Wunused-parameter -Wuninitialized -O1 -g1 -pthread   -c -o gsl_rng__vax.o gsl_rng__vax.c
gcc -std=gnu99 -DUNIX -Dlinux -DALSA -D_FILE_OFFSET_BITS=64 `pkg-config --cflags gtk+-2.0` -Werror=missing-prototypes -Werror=implicit -Wreturn-type -Wunused -Wunused-parameter -Wuninitialized -O1 -g1 -pthread   -c -o gsl_rng__waterman14.o gsl_rng__waterman14.c
gcc -std=gnu99 -DUNIX -Dlinux -DALSA -D_FILE_OFFSET_BITS=64 `pkg-config --cflags gtk+-2.0` -Werror=missing-prototypes -Werror=implicit -Wreturn-type -Wunused -Wunused-parameter -Wuninitialized -O1 -g1 -pthread   -c -o gsl_rng__zuf.o gsl_rng__zuf.c
gcc -std=gnu99 -DUNIX -Dlinux -DALSA -D_FILE_OFFSET_BITS=64 `pkg-config --cflags gtk+-2.0` -Werror=missing-prototypes -Werror=implicit -Wreturn-type -Wunused -Wunused-parameter -Wuninitialized -O1 -g1 -pthread   -c -o gsl_roots__bisection.o gsl_roots__bisection.c
building of '/nix/store/xfbxq80d9arx5d9xm8gn1qs7q0b6n8vz-praat-6.0.37.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/xfbxq80d9arx5d9xm8gn1qs7q0b6n8vz-praat-6.0.37.drv' failed
```
