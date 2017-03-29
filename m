From: "bugereport" <bugereport@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wine is broken on NixOS 16.09
Date: Wed, 29 Mar 2017 15:07:36 +0000
Message-ID: <24446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24446
X-GitHub-Login: bugereport
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It fails after quite a time of  20min?? Of compilation with:

make[1]: *** [Makefile:293: schannel_gnutls.o] Error 1
make[1]: Leaving directory '/tmp/nix-build-wine-1.8.3.drv-0/wine-1.8.3/dlls/secur32'
make: *** [Makefile:16452: dlls/secur32] Error 2
builder for ‘/nix/store/b9l7spdr22mj864lpm5iybxpfpdzcxjr-wine-1.8.3.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/gi5i3l23avrmbwih8c7xjlw8vp7jm1c8-playonlinux-4.2.10.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/gi5i3l23avrmbwih8c7xjlw8vp7jm1c8-playonlinux-4.2.10.drv’ failed

### Steps to reproduce
nix-env -i playonlinux 

## Technical details
Linux huenix 4.4.56 #1-NixOS SMP Wed Mar 22 11:17:51 UTC 2017 x86_64 GNU/Linux
16.09.1904.4da11d7 (Flounder)
nix-env (Nix) 1.11.8
"16.09.1904.4da11d7"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24446
