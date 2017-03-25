From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix pulseaudio device access: #24259
Date: Sat, 25 Mar 2017 02:36:43 +0000
Message-ID: <24268.c289182811@nixpkgs.nixlore.dev>
In-Reply-To: <24268@nixpkgs.nixlore.dev>
References: <24268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24268#issuecomment-289182811
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is `no space left on device`:
```

kmk_builtin_append: failed to fclose '/run/user/1000/nix-build-virtualbox-5.1.18.drv-2/VirtualBox-5.1.18/out/linux.amd64/release/obj/VBoxOGLhostcrstate/state_tracker/state_multisample.o.dep'!: No space left on device
kmk: *** [/run/user/1000/nix-build-virtualbox-5.1.18.drv-2/VirtualBox-5.1.18/out/linux.amd64/release/obj/VBoxOGLhostcrstate/state_tracker/state_multisample.o] Error 1
kmk: *** Deleting file `/run/user/1000/nix-build-virtualbox-5.1.18.drv-2/VirtualBox-5.1.18/out/linux.amd64/release/obj/VBoxOGLhostcrstate/state_tracker/state_multisample.o'
kmk: *** Waiting for unfinished jobs....
{standard input}: Assembler messages:
{standard input}: Fatal error: can't write 121 bytes to section .rodata.str1.8 of /run/user/1000/nix-build-virtualbox-5.1.18.drv-1/VirtualBox-5.1.18/out/linux.amd64/release/obj/VBoxOGLhostcrstate/state_tracker/state_lists.o because: 'No space left on device
```
