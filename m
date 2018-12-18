From: "nornagon" <nornagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Tue, 18 Dec 2018 04:05:58 +0000
Message-ID: <5829.c448089422@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-448089422
X-GitHub-Login: nornagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this when trying to install nixOS 18.09 on a NUC8i7. What worked for me was to try a newer kernel (4.19.9, which i got [here](https://hydra.nixos.org/build/85973262)) and boot _with_ modeset, i.e. not using the `nomodeset` option. Hypothesis: GRUB seems to leave the video card in a bad state, but once the i915 driver kicks in it fixes things up.

I saw this in `dmesg` which looks suspicious:
```
efifb: invalid framebuffer address
```
It shows up with or without `nomodeset`, but when `nomodeset` is present on the command line, the video card never properly boots up and it stays on black screen forever. Without `nomodeset`, the screen goes black immediately after pressing `Enter` on the GRUB screen, but starts showing things after about 10 seconds.

This launchpad bug might be relevant? https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1785033

Note: once nixos is actually installed, there don't seem to be any issues. Must be just an issue with the livecd.

NB: if you try this method, make sure you [use linuxPackages_latest](https://nixos.wiki/wiki/Choose_your_kernel_on_NixOS) when you install!
