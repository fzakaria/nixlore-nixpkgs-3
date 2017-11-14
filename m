From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tracking] aarch64 build on Packet Type 2A
Date: Tue, 14 Nov 2017 06:08:02 +0000
Message-ID: <31606.c344156105@nixpkgs.nixlore.dev>
In-Reply-To: <31606@nixpkgs.nixlore.dev>
References: <31606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31606#issuecomment-344156105
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I expect EFI GRUB installation to be easier as non-root than legacy GRUB installation, given how much 'simpler' it is. There you just write the files to a filesystem and you are done. In legacy mode, you write some stuff to the MBR, some raw sectors to the unpartitioned space between the MBR and the first filesystem, then some files to the filesystem again... with all those three parts somehow co-operating, which sounds like it would require determining whether the `/boot` filesystem is on the same device that you run `grub-install` on...

With that said, wow https://dev.openwrt.org/browser/trunk/target/linux/x86/image/Makefile?rev=49407#L69 indeed does look promising.
