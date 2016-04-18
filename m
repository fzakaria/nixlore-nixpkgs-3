From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] installer: simple PXE bootable NixOS installer
Date: Mon, 18 Apr 2016 22:40:36 +0000
Message-ID: <14740.c211614067@nixpkgs.nixlore.dev>
In-Reply-To: <14740@nixpkgs.nixlore.dev>
References: <14740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14740#issuecomment-211614067
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a NixOS 'member', so others should decide whether it's worth merging in its current state.
@fpletz and @domenkozar seemed interested/experienced in iPXE booting for NixOS. What do you think? Is this viable for merging once it is tested on physical machines?

Just to note: this adds a module that creates a kernel+initrd+ipxe file with everything included to boot using iPXE/PXE. A squashfs file is generated that is embedded inside initrd. That means it is not needed to host squashfs (or nfs or something similar) separately. It seems like a good fit for netboot.xyz too.
