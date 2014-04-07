From: "vol-zz-swa-zz-gen" <vol-zz-swa-zz-gen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues brought on by open source Radeon Driver.
Date: Mon, 07 Apr 2014 14:39:42 +0000
Message-ID: <1842.c39738121@nixpkgs.nixlore.dev>
In-Reply-To: <1842@nixpkgs.nixlore.dev>
References: <1842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1842#issuecomment-39738121
X-GitHub-Login: vol-zz-swa-zz-gen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Of course.

On a default install of Nixos version 14.02pre39818.c11f32a (Baboon) while using the ati-driver version 13.251, with flashplayer 11.2.202.341 from the repository and with hardware video acceleration enabled, all flash videos are tinted blue.  But when un-checking the "Enable hardware acceleration" option the video returns to normal colors.  Also, one can go to the non-free AMD/ATI driver or uninstall the package libvdpau1, those methods will also have the video return to normal colors.

This  issue of "blue tinting" is caused because flashplayer 11.2 and later versions,  by default, use hardware video acceleration.  And in order for it to use hardware acceleration on your system it must use VDPAU.  This problem is most common in Nvidia cards, because Nvidia drivers support VDPAU.  And flash does not play nice with VDPAU.  And it is extremely easy to fix this on an Nvidia based machine, in ~/.xinitrc one just pastes "VDPAU_NVIDIA_NO_OVERLAY=1" into their file save and the issue is gone.

But this can happen to Radeon users to, if they use the open source driver.  Because the opensource ATI/AMD driver released for Radeon 4000+ graphics cards supports VDPAU acceleration.  A possible fix would be to ship the proprietary "fglrx" driver by default or ship the distro with out the libvdpau1 library.  It would be important to keep the libdpau1 library in the ports tree because other software also uses that package, and if users want their VLC player, to use hardware acceleration they would need that package.

The other issues that I was having were just because Rekonq web browser was not working properly.
