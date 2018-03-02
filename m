From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update VapourSynth
Date: Fri, 02 Mar 2018 21:11:29 +0000
Message-ID: <35882.c370053536@nixpkgs.nixlore.dev>
In-Reply-To: <35882@nixpkgs.nixlore.dev>
References: <35882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35882#issuecomment-370053536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35882&attempt_id=1e4ad2f8-7aac-4a6b-9bc1-6f5414fcdfe0)

Partial log (click to expand)
```
src/core/cpufeatures.c: In function 'getCPUFeatures':
src/core/cpufeatures.c:97:2: error: #error Do not know how to get CPU features on Linux.
 #error Do not know how to get CPU features on Linux.
  ^~~~~
src/core/cpufeatures.c:78:24: warning: unused variable 'hwcap' [-Wunused-variable]
     unsigned long long hwcap = getauxval(AT_HWCAP);
                        ^~~~~
make: *** [Makefile:1325: src/core/libvapoursynth_la-cpufeatures.lo] Error 1
builder for '/nix/store/66v0aw6v0alkd5szx3qy976b0wjlwmbd-vapoursynth-R43.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/66v0aw6v0alkd5szx3qy976b0wjlwmbd-vapoursynth-R43.drv' failed
```
