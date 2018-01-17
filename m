From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel-less profile/module in nixpkgs/nixos?
Date: Wed, 17 Jan 2018 17:56:08 +0000
Message-ID: <33940.c358387958@nixpkgs.nixlore.dev>
In-Reply-To: <33940@nixpkgs.nixlore.dev>
References: <33940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33940#issuecomment-358387958
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say propose the following.
We could start small and keep the other occurrences of `isContainer`:

```nix
# nixos/modules/profiles/no-kernel.nix
{
   boot.loader.initScript = true;

   ## the following options must be added:
   # affects nixos/modules/system/activation/top-level.nix 
   # and nixos/modules/system/boot/modprobe.nix
   # and nixos/modules/system/boot/stage-1.nix
   # -> this should replace the existing isContainer usage.
   system.installKernel = true;
   # nixos/modules/system/boot/loader/grub/grub.nix
   boot.loader.enable = true;
   
   ## instead of using installKernel in nixos/modules/system/boot/stage-1.nix, 
   # there could be a `boot.initrd.enable` for cases where can provide a initrd but no kernel - is there a use case that?
   #boot.initrd.enable = true;
}
```
