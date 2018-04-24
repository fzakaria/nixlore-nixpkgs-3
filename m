From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonfly-reverb: init at 0.9.1
Date: Tue, 24 Apr 2018 09:45:57 +0000
Message-ID: <38806.c383871382@nixpkgs.nixlore.dev>
In-Reply-To: <38806@nixpkgs.nixlore.dev>
References: <38806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38806#issuecomment-383871382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38806&attempt_id=0c7345d5-f1da-4ae5-8757-ffc630089008)

Attempted: dragonfly-reverb

Partial log (click to expand)
```
make -C freeverb3
make[1]: Entering directory '/build/dragonfly-reverb/freeverb3'
gcc libsamplerate2/samplerate.c -Wall -Wextra -pipe -MD -MP -fPIC -DPIC -DNDEBUG -O2 -mtune=generic -msse -msse2 -fdata-sections -ffunction-sections -fvisibility=hidden -std=c99  -I. -DLIBSRATE2_FLOAT -c -o samplerate.c.o
gcc: error: unrecognized command line option '-msse'; did you mean '-fdse'?
gcc: error: unrecognized command line option '-msse2'
make[1]: *** [Makefile:27: samplerate.c.o] Error 1
make[1]: Leaving directory '/build/dragonfly-reverb/freeverb3'
make: *** [Makefile:14: libs] Error 2
builder for '/nix/store/l240nf1330286zhcr1k0v88nwdx8z68z-dragonfly-reverb-0.9.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/l240nf1330286zhcr1k0v88nwdx8z68z-dragonfly-reverb-0.9.1.drv' failed
```
