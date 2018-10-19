From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Fri, 19 Oct 2018 23:10:39 +0000
Message-ID: <48286.c431523986@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-431523986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=f510f3c8-79ea-482f-bdfb-e6631f842779)

Attempted: dfu-programmer, gcc, newlib, qmk_firmware, stdenv

The following builds were skipped because they don't evaluate on aarch64-linux: avrdudess, opentx

Partial log (click to expand)
```
make[1]: *** [tmk_core/rules.mk:286: .build/z150_blackheart_default.elf] Error 1
Making zeal60 with keymap default                                                                      [OK]
Making zeal65 with keymap default                                                                      [OK]
Making zen/rev1 with keymap default                                                                    [OK]
Making zen/rev1 with keymap default                                                                    [OK]
Making zlant with keymap default                                                                       [OK]
Make finished with errors
make: *** [Makefile:544: all:default] Error 1
builder for '/nix/store/g6kdngcpb0q0cja3h82413ms3ypi2d39-qmk_firmware-0.6.144.drv' failed with exit code 2
error: build of '/nix/store/g6kdngcpb0q0cja3h82413ms3ypi2d39-qmk_firmware-0.6.144.drv' failed
```
