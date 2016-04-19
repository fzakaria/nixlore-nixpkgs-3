From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] installer: simple PXE bootable NixOS installer
Date: Tue, 19 Apr 2016 14:59:15 +0000
Message-ID: <14740.c211965692@nixpkgs.nixlore.dev>
In-Reply-To: <14740@nixpkgs.nixlore.dev>
References: <14740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14740#issuecomment-211965692
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 2 parts for the documentation: iPXE installer and the iPXE module. The documentation for the installer should cover all steps to build and boot the iPXE file:

##

To build the necessary files use:
```
nix-build -A netboot <nixos/release.nix>
```
This will result in a directory with `bzImage`, `initrd` and `netboot.ipxe`.

To make the files available over HTTP we use:
```
darkhttpd result/
```
In this example we assume `darkhttpd` is listening on `http://myhost:8080/`.

Now boot a system using iPXE, press `Ctrl+b` upon startup to enter the iPXE command line. Next enter the following commands:
```
dhcp
chain --autofree http://myhost:8080/netboot.ipxe
```
For more information see [the iPXE documentation](http://ipxe.org/cmdline).

##

Though `darkhttpd` might not be as well-known to be simple for most people. It is also somewhat the manual way of doing things.

Ideally people shouldn't need to host the installer themselves and Hydra would host the 3 files. People just need to use iPXE to boot the NixOS installer that way. Or even simpler, use netboot.xyz.

As for the module, the NixOS manual doesn't document each module separately, but it does refer to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/module-list.nix, so I guess `netboot.nix` should be added there.
