From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 31 Mar 2015 08:22:54 +0000
Message-ID: <4678.c87992767@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-87992767
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that I get different results from the build process than @vcunat or @lethalman. I presume it has something to do with `useChroot`. I have tried building the image on 2 machines, one ArchLinux with chroot disabled, one on NixOS with `nix.useChroot` enabled in configuration.nix. Both are booting through Qemu and I also tested the image generated with NixOS on my UEFI hardware. There must still be something different in my environment that makes my builds result in different images. Just to be sure, how can I verify whether `useChroot` is actually working on NixOS?

@vcunat 
Just to be sure it isn't hardware: does booting through Qemu for you at all?

Presuming it won't boot through Qemu. Is there a way to verify that we are indeed building the exact same system with exactly the same environment? What path does your build result in? Is it also `/nix/store/6b50r6vfqnjiwcbjwc30lpx1i5wszi9s-iso9660-image/iso/nixos-minimal-15.05pre56789.gfedcba-x86_64-linux.iso`?
