From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee gives an error on ThinkPad - DRM interface version 1.4: Permission denied
Date: Wed, 02 Nov 2016 02:46:30 +0000
Message-ID: <20009.c257757650@nixpkgs.nixlore.dev>
In-Reply-To: <20009@nixpkgs.nixlore.dev>
References: <20009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20009#issuecomment-257757650
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly Bumblebee errors are not informative. Seen a lot of bug reports in Bumblebee tracker with all similar errors but different issues underneath. For example I have `/dev/dri/card0: failed to set DRM interface version 1.4: Permission denied` too, but only in `systemctl status bumblebeed` output and Bumblebee works fine here. These reports usually have Xorg log though, dunno where it is on NixOS (the [only hint](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/xserver.nix#L554) I see), and that probably would be useful to debug issues.

Do optirun and primusrun at least work using internal display? So no `hardware.bumblebee.connectDisplay = true` and external monitor connected. 

Found articles on using Bumblebee with external monitor on your hardware like [this one](http://www.unixreich.com/blog/2013/linux-nvidia-optimus-on-thinkpad-w520w530-with-external-monitor-finally-solved/) and there is some trickery involved. There is more actual [russian writeup](https://translate.google.ru/translate?sl=ru&tl=en&js=y&prev=_t&hl=ru&ie=UTF-8&u=http%3A%2F%2Fhtrd.su%2Fwiki%2Fzhurnal%2F2014%2F11%2F13%2Flinux_thinkpad_t530_i_minidp_displayport&edit-text=) from it, but exactly about your laptop, which states that at least you should have `intel-virtual-output` binary installed (cast @paraseba ).

P.S.: https://github.com/Bumblebee-Project/Bumblebee/wiki/Multi-monitor-setup
