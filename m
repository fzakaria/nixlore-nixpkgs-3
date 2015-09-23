From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox VMs cause hard lockups with linux 3.18(?)
Date: Wed, 23 Sep 2015 10:20:35 +0000
Message-ID: <9912.c142556924@nixpkgs.nixlore.dev>
In-Reply-To: <9912@nixpkgs.nixlore.dev>
References: <9912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9912#issuecomment-142556924
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat oh that is disconcerting! Here is some info on my current system:

```
➜  ~ uname -a
Linux lorax 3.14.51 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
```

```
➜  ~ modinfo nvidia
filename:       /run/current-system/kernel-modules/lib/modules/3.14.51/misc/nvidia.ko
alias:          char-major-195-*
version:        304.125
supported:      external
license:        NVIDIA
alias:          pci:v000010DEd00000E00sv*sd*bc04sc80i00*
alias:          pci:v000010DEd00000AA3sv*sd*bc0Bsc40i00*
alias:          pci:v000010DEd*sv*sd*bc03sc02i00*
alias:          pci:v000010DEd*sv*sd*bc03sc00i00*
depends:        drm,agpgart,i2c-core
vermagic:       3.14.51 SMP mod_unload modversions 
parm:           NVreg_EnableVia4x:int
parm:           NVreg_EnableALiAGP:int
parm:           NVreg_ReqAGPRate:int
parm:           NVreg_EnableAGPSBA:int
parm:           NVreg_EnableAGPFW:int
parm:           NVreg_Mobile:int
parm:           NVreg_ResmanDebugLevel:int
parm:           NVreg_RmLogonRC:int
parm:           NVreg_ModifyDeviceFiles:int
parm:           NVreg_DeviceFileUID:int
parm:           NVreg_DeviceFileGID:int
parm:           NVreg_DeviceFileMode:int
parm:           NVreg_RemapLimit:int
parm:           NVreg_UpdateMemoryTypes:int
parm:           NVreg_InitializeSystemMemoryAllocations:int
parm:           NVreg_UseVBios:int
parm:           NVreg_RMEdgeIntrCheck:int
parm:           NVreg_UsePageAttributeTable:int
parm:           NVreg_EnableMSI:int
parm:           NVreg_MapRegistersEarly:int
parm:           NVreg_RegisterForACPIEvents:int
parm:           NVreg_RegistryDwords:charp
parm:           NVreg_RmMsg:charp
parm:           NVreg_NvAGP:int
```

```
➜  ~ X -version

X.Org X Server 1.17.2
Release Date: 2015-06-16
X Protocol Version 11, Revision 0
Build Operating System: Linux 3.14.27 x86_64 
Current Operating System: Linux lorax 3.14.51 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64
Kernel command line: BOOT_IMAGE=(hd0,msdos1)//kernels/q2hkkbh0nazpcqk0g8qjl8h7n6vx8mbv-linux-3.14.51-bzImage systemConfig
=/nix/store/3bxrg51jaclycd6if4lxp4zdv8ls2v6d-nixos-16.03pre68782.54e430a init=/nix/store/3bxrg51jaclycd6if4lxp4zdv8ls2v6d
-nixos-16.03pre68782.54e430a/init loglevel=4
Build Date: 09 September 2015  02:07:07AM

Current version of pixman: 0.32.6
    Before reporting problems, check http://wiki.x.org
    to make sure that you have the latest version.
```

I live on the `nixos-unstable` channel, so far quite happily!  :)
