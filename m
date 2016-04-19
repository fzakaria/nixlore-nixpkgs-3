From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] installer: simple PXE bootable NixOS installer
Date: Tue, 19 Apr 2016 13:35:18 +0000
Message-ID: <14740.c211925101@nixpkgs.nixlore.dev>
In-Reply-To: <14740@nixpkgs.nixlore.dev>
References: <14740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14740#issuecomment-211925101
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar, it's unclear if you're saying that this will not be merged until the branch includes documentation, but if that is the case please provide more specific instructions as to where that documentation needs to live and how detailed it needs to be.

Below is some sample documentation text. I'm not sure how much detail we should provide as it could devolve into documenting how to set up an entire PXE boot infrastructure which seems out-of-scope.

# Installing NixOS using the "netboot" media

These instructions assume that you have an existing PXE or iPXE infrastructure and simply want to add the NixOS installer as another option.
1. Obtain netboot media consisting of:
   - `bzImage` -- the Linux kernel
   - `initrd` -- the initrd file
   - `netboot.ipxe` -- an example ipxe script demonstrating the appropriate kernel command line arguments for this image
2. Place the `bzImage`, `initrd`, and optionally, the `netboot.ipxe` script on your HTTP/TFTP server
3. Rename and/or customize the `netboot.ipxe` script with any required paths before the file names
4. If you are not using the included `netboot.ipxe` file, make sure that when booted the kernel will get the appropriate kernel command line arguments that are included in it.
5. Boot over the network
6. Follow the NixOS installation guide as though you had booted from a CD.
