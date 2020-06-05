From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] np2kai: init at 0.86rev22
Date: Fri, 05 Jun 2020 09:05:10 +0000
Message-ID: <68328.c639355523@nixpkgs.nixlore.dev>
In-Reply-To: <68328@nixpkgs.nixlore.dev>
References: <68328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68328#issuecomment-639355523
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is a bit hard to follow, guess that is the reason why.

I'll try to explain the expression abit, maybe that helps with evaluating it.

The emulator has separate 16-Bit and 32-Bit build options. The bitness relates to the range of system models that are being emulated, with 16-Bit software not always supporting being run on a 32-Bit model, and the other way around never being an option.

It can target multiple graphical frontends, currently packaged are SDL (1 and 2) and X11 on Linux with GTK2 (3 is broken upstream). Each frontend can be targeted by either bitness build. The expression isn't completely flexible, picking 16-Bit SDL and 32-Bit X11 for example isn't possible.

Additionally, the X11 version has an optional build that uses HAXM virtualization to improve performance. The build for this succeeds and launches, but it segfaults very quickly. I assume that's due to the HAXM kernel module missing, as mentioned in the comment. It might work on a non-NixOS system with the appropriate kernel module, but I haven't tested this. I don't know how to package third-party kernel modules, maybe someone could point me into the right direction.

The SDL build is cross-platform (Windows, macOS, Linux), I've personally only been able to verify that the Linux builds & retroarch core works. I walked a friend through the Nix installation on macOS and they told me the SDL one worked as well.

I tried to accommodate as many of those options as possible. I've been using this expression (the stand-alone one, not the retroarch build) since I initially opened the PR and everything works as expected.

Proper execution requires compatible BIOS images, a ROM / compatible bitmap replacement for the onboard chip responsible for onscreen text and, depending on the selected sound hardware, some samples from a rompling component in the version-specific configuration directory (e.g. X11 32-Bit -> `~/.config/xnp21kai/`). This should be able to launch into either the on-board BASIC environment or an error screen (centered kanas) telling you that no bootable medium was found. A hard drive, floppy disk or CD images to run on the emulated machine would let you test the entire functionalities of the emulator. If this is unviable for you, I could take screenshots or a video to show that it works, with the right local configuration.

Edit: Here are some screenshots.
SDL, 16-Bit, BASIC ROM
![NP2kai-BASIC](https://user-images.githubusercontent.com/23431373/83943006-e5f52e00-a7f8-11ea-8825-3cf7933b5175.png)
X11, 32-Bit, Game
![XNP21kai-game](https://user-images.githubusercontent.com/23431373/83943034-0fae5500-a7f9-11ea-9b10-aea77381674d.png)
