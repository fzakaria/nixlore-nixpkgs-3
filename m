From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/refind: init
Date: Mon, 11 Nov 2019 02:57:46 +0000
Message-ID: <58121.c552273518@nixpkgs.nixlore.dev>
In-Reply-To: <58121@nixpkgs.nixlore.dev>
References: <58121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58121#issuecomment-552273518
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is fine if only "as removable" is tested, just like it is fine for GRUB2.

The current test driver makes it impossible to sanely test with a writable nvram. I tried adding the ability to do so, but there are just too many assumptions in the current test driver. In addition there is the new test driver in python, so I'm not too keen on improving anything for now :/. Either I need to port the installer test to python, or I have to rework the perl test driver which may be soon deprecated, if not removed.

Basically, the issue is two-fold:

 * The first boot cannot be configured with qemu flags. The first boot is always as legacy boot.
 * Then, once fixed, the test driver must use `pflash` options to setup the EFI.

Something similar to the following, where there is the OVMF code (the EFI), and another *writable* drive for the NVRAM. Unverified still, but the secondary drive *may* need to be started from a copy of OVMF_VARS.

```
-drive if=pflash,format=raw,readonly,file=$args->{efi} 
-drive if=pflash,format=raw,file=$tmpDir/vm-state-machine/nvram.fd
```
