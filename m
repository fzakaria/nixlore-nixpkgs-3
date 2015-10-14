From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start display-manager.service on LiveCD
Date: Wed, 14 Oct 2015 02:26:52 +0000
Message-ID: <10381.c147905862@nixpkgs.nixlore.dev>
In-Reply-To: <10381@nixpkgs.nixlore.dev>
References: <10381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10381#issuecomment-147905862
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out the problem. My MacBook Pro has an AMD Radeon GPU, and without further customization, the graphical installer ISO image attempts to load the free `radeon` kernel module, but that fails because it does not support `nomodeset`, which is a kernel parameter [added by default in the ISO image](https://github.com/NixOS/nixpkgs/blob/709470f2c0bd83395f14fc7445a8a9793c0ceaa5/nixos/modules/installer/cd-dvd/iso-image.nix#L233).

[Here's a description of what `nomodeset` does](http://askubuntu.com/questions/207175/what-does-nomodeset-do):

> The newest kernels have moved the video mode setting into the kernel. So all the programming of the hardware specific clock rates and registers on the video card happen in the kernel rather than in the X driver when the X server starts.. This makes it possible to have high resolution nice looking splash (boot) screens and flicker free transitions from boot splash to login screen. Unfortunately, on some cards this doesnt work properly and you end up with a black screen. Adding the nomodeset parameter instructs the kernel to not load video drivers and use BIOS modes instead until X is loaded.

In order to start the X server, I have to wait for Gummiboot to come up, then I type "e", which let's me edit the kernel parameters. If you scroll over to the far right, you can remove the "nomodeset" parameter. After hitting enter and waiting for NixOS to boot up, `start display-manager` will then work.
