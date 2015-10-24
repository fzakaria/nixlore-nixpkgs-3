From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS UEFI installation instructions incomplete
Date: Sat, 24 Oct 2015 18:02:56 +0000
Message-ID: <9096.c150838075@nixpkgs.nixlore.dev>
In-Reply-To: <9096@nixpkgs.nixlore.dev>
References: <9096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9096#issuecomment-150838075
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you make /boot an esp formatted as fat and set
boot.loader.grub.efiSupport = true and set boot.loader.grub.device =
"nodev" it should produce an efi only install.
On Sat, Oct 24, 2015 at 10:50 AM TTimTT notifications@github.com wrote:

> I have been hanging around in irc but didn't found any help though,
> 
> I realised that there is a boot.loader.grub.efiSupport option existing,
> Although when calling nixos-install, grub_legay is used and not grub_efi.
> 
> This can be force by overriding pkgs: grub = grub_efi.
> Though it seems dirty.
> 
> Is it a new feature? I have spent few days now on booting NixOs with grub
> efi in an easy way without any success and was wondering if there was any
> "in progress" documentation?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9096#issuecomment-150837057.
