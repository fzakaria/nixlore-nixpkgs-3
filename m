From: "alex-giusi-tiri" <alex-giusi-tiri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc doesn't cross-compile to AArch64 on 19.09
Date: Thu, 21 Nov 2019 23:20:21 +0000
Message-ID: <70406.c557316521@nixpkgs.nixlore.dev>
In-Reply-To: <70406@nixpkgs.nixlore.dev>
References: <70406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70406#issuecomment-557316521
X-GitHub-Login: alex-giusi-tiri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this same kind of issue, but on x86_64, without cross-compiling, when using `nix-env --install --file '<nixpkgs>' --attr userPackages` (I am managing my user packages as described on [NixOS FAQ](https://nixos.wiki/wiki/FAQ#How_can_I_manage_software_with_nix-env_like_with_configuration.nix.3F)), after updating my user channel to 19.09; however, even after changing my user back to other channels (manual link addition + --update; not --rollback) (the system channel remains unchanged (at 19.09)), this same-hashed glibc derivation would still be tried to be built, so I am just staying on the 19.09 channel for now, for my user. ~~I am not sure what needs glibc to be built or how to find out~~ (I have `glibc` listed in my `userPackages`):
```bash
$ tail -n 16 nix-env-glibc.log;
nss_nisplus/nisplus-parser.c: In function '_nss_nisplus_parse_pwent':
nss_nisplus/nisplus-parser.c:90:7: error: 'strncpy' destination unchanged after copying no bytes [-Werror=stringop-truncation]
       strncpy (first_unused, numstr, len);
       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
nss_nisplus/nisplus-parser.c:106:7: error: 'strncpy' destination unchanged after copying no bytes [-Werror=stringop-truncation]
       strncpy (first_unused, numstr, len);
       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [../o-iterator.mk:9: /build/build/nis/nisplus-parser.os] Error 1
make[2]: Leaving directory '/build/glibc-2.27/nis'
make[1]: *** [Makefile:215: nis/others] Error 2
make[1]: Leaving directory '/build/glibc-2.27'
make: *** [Makefile:9: all] Error 2
builder for '/nix/store/xkdyms6r0r1l8yvlpfbk4sd0n53r9bzz-glibc-2.27.drv' failed with exit code 2
cannot build derivation '/nix/store/87nxhb1a795av67101x8yzgvw38s5p5z-user-packages.drv': 1 dependencies couldn't be built
error: build of '/nix/store/87nxhb1a795av67101x8yzgvw38s5p5z-user-packages.drv' failed
```
The rest of my system is 19.09:
```bash
$ nixos-version;
19.09.1292.e1843646b04 (Loris)
$ nixos-version --hash;
e1843646b04fb564abf6330a9432a76df3269d2f
```
[1] [NixOS FAQ](https://nixos.wiki/wiki/FAQ#How_can_I_manage_software_with_nix-env_like_with_configuration.nix.3F)
[2] [nix-env-glibc.log](https://github.com/NixOS/nixpkgs/files/3877062/nix-env-glibc.log)
[3] e1843646b04fb564abf6330a9432a76df3269d2f
