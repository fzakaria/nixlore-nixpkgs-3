From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimg: 2.7 -> 2.7.4
Date: Wed, 28 Feb 2018 18:36:23 +0000
Message-ID: <36105.c369337993@nixpkgs.nixlore.dev>
In-Reply-To: <36105@nixpkgs.nixlore.dev>
References: <36105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36105#issuecomment-369337993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36105&attempt_id=fe52fc4d-a8d9-489f-8268-5084edece8e4)

Partial log (click to expand)
```
src/core/cpufeatures.c:97:2: error: #error Do not know how to get CPU features on Linux.
 #error Do not know how to get CPU features on Linux.
  ^~~~~
src/core/cpufeatures.c:78:24: warning: unused variable 'hwcap' [-Wunused-variable]
     unsigned long long hwcap = getauxval(AT_HWCAP);
                        ^~~~~
make: *** [Makefile:1324: src/core/libvapoursynth_la-cpufeatures.lo] Error 1
builder for '/nix/store/9kbhibh883iwd3vyikpn43k89021skh0-vapoursynth-R40.drv' failed with exit code 2
cannot build derivation '/nix/store/k0cax146880k23crshzkbld9pmlddfb7-vapoursynth-mvtools-19.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/9kbhibh883iwd3vyikpn43k89021skh0-vapoursynth-R40.drv', '/nix/store/k0cax146880k23crshzkbld9pmlddfb7-vapoursynth-mvtools-19.drv' failed
```
