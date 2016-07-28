From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox does not build with NixOS unstable
Date: Thu, 28 Jul 2016 03:27:27 +0000
Message-ID: <17280.c235791069@nixpkgs.nixlore.dev>
In-Reply-To: <17280@nixpkgs.nixlore.dev>
References: <17280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17280#issuecomment-235791069
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/benley/nixpkgs/commit/ee1e6c0c309b09ba7af69cda248e3cea7a09f469 is a partial update, if someone wants to take over from here.  I'm having trouble getting it to compile:

```
kBuild: Compiling DisasmR0 - /tmp/nix-build-virtualbox-5.1.2-4.4.14.drv-0/VirtualBox-5.1.2/src/VBox/Disassembler/DisasmCore.cpp
/tmp/nix-build-virtualbox-5.1.2-4.4.14.drv-0/VirtualBox-5.1.2/src/VBox/Disassembler/DisasmCore.cpp:1:0: error: code model kernel does not support PIC mode
 /* $Id: DisasmCore.cpp $ */
 ^
kmk: *** [/tmp/nix-build-virtualbox-5.1.2-4.4.14.drv-0/VirtualBox-5.1.2/out/linux.amd64/release/obj/DisasmR0/DisasmCore.o] Error 1
The failing command:
@g++ -c -O2 -fno-pie -nostdinc -g -pipe  -pedantic -Wshadow -Wall -Wextra -Wno-missing-field-initializers -Wno-unused -Wno-trigraphs -fdiagnostics-show-option -Wno-unused-parameter    -Wlogical-op   -Wno-long-long  -Wno-variadic-macros -O2 -mtune=generic -fno-omit-frame-pointer -fno-strict-aliasing -fno-exceptions -fno-stack-protector -fno-common -fvisibility-inlines-hidden -fvisibility=hidden -DVBOX_HAVE_VISIBILITY_HIDDEN -DRT_USE_VISIBILITY_DEFAULT -fno-rtti  -m64 -mno-red-zone -mcmodel=kernel -mno-sse -mno-mmx -mno-sse2 -mno-3dnow -fno-asynchronous-unwind-tables -I/tmp/nix-build-virtualbox-5.1.2-4.4.14.drv-0/VirtualBox-5.1.2/include/iprt/nocrt -I/tmp/nix-build-virtualbox-5.1.2-4.4.14.drv-0/VirtualBox-5.1.2/out/linux.amd64/release/obj/DisasmR0/dtrace -I/tmp/nix-build-virtualbox-5.1.2-4.4.14.drv-0/VirtualBox-5.1.2/include -I/tmp/nix-build-virtualbox-5.1.2-4.4.14.drv-0/VirtualBox-5.1.2/out/linux.amd64/release -DVBOX -DVBOX_OSE -DVBOX_WITH_64_BITS_GUESTS -DVBOX_WITH_REM -DVBOX_WITH_RAW_MODE -DRT_OS_LINUX -D_FILE_OFFSET_BITS=64 -DRT_ARCH_AMD64 -D__AMD64__ -DVBOX_WITH_DEBUGGER -DIN_RING0 -DIN_RING0_AGNOSTIC -DIPRT_NO_CRT -DRT_WITH_NOCRT_ALIASES -DHC_ARCH_BITS=64 -DGC_ARCH_BITS=64 -DVBOX_WITH_DTRACE -DVBOX_WITH_DTRACE_R0 -DIN_DIS -DIN_RT_R0 -DDIS_CORE_ONLY -Wp,-MD,/tmp/nix-build-virtualbox-5.1.2-4.4.14.drv-0/VirtualBox-5.1.2/out/linux.amd64/release/obj/DisasmR0/DisasmCore.o.dep -Wp,-MT,/tmp/nix-build-virtualbox-5.1.2-4.4.14.drv-0/VirtualBox-5.1.2/out/linux.amd64/release/obj/DisasmR0/DisasmCore.o -Wp,-MP -o /tmp/nix-build-virtualbox-5.1.2-4.4.14.drv-0/VirtualBox-5.1.2/out/linux.amd64/release/obj/DisasmR0/DisasmCore.o /tmp/nix-build-virtualbox-5.1.2-4.4.14.drv-0/VirtualBox-5.1.2/src/VBox/Disassembler/DisasmCore.cpp
kmk: *** Waiting for unfinished jobs....
kmk: *** Exiting with status 2
```

Possibly related to stuff discussed over here: https://bugs.launchpad.net/ubuntu/+source/nvidia-graphics-drivers-361/+bug/1574838
