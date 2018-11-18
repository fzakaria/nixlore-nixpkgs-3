From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rock64 SD image support
Date: Sun, 18 Nov 2018 07:11:19 +0000
Message-ID: <35166.c439672705@nixpkgs.nixlore.dev>
In-Reply-To: <35166@nixpkgs.nixlore.dev>
References: <35166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35166#issuecomment-439672705
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a couple of projects on GitHub defining bootable images for the [Rock64][rock64-nix] and [Samsung Chromebook Plus][kevin-nix]. I would like to get these integrated upstream if I can. I haven't found a lot of time to work on these projects lately.

Some context: To make an image bootable, it requires a boot loader. The current images assume the board can bring its own boot loader, or in the case of the RPi, provides one in a fat partition. The rock64 can bring its own boot loader, but it can also read one from the card if it's [located at lba 64][rock64-uboot-in-image]. The chromebook plus uses the [depthcharge][depthcharge-module] boot loader, which uses [gpt metadata to locate the kernel][depthcharge-partition].

(I believe there's a possible simplification here. Presently the image splits /boot (fat) and / (ext4), but uboot can read ext4. We could put _only_ the RPi specific boot support files in a fat partition, and have /boot and / be the same ext4. This would require extending the ext4 image builder to allow including files outside of the nix store, but it's not hard, only fiddly. Then we can remove the section on the wiki about resizing it).

In the SBC space it's also idiomatic to have an sd image that's not only bootable, but also usable as the current system. This seems a bit odd, like distributing linux distributions as hard drive images, instead of bootable live environments that contain installers, but it's the way things are. If not for this requirement, we could save a lot of download and card writing time by using the same squashfs style as the main installer. I've switched my repos to compressing the images with xz which reduces them from ~2gb to ~300mb, but this means you can't just grab any flashing tool and write the image, but also have to find an xz decompressor.

From the above, what's the preferred approach for making images for new devices? The options, in order of my most preferred to least preferred, seem to be:
 - Make an image for each device with the optimal kernel that has exactly the right configuration of bootloader, serial port, and so forth. Without compression this means each device adds 2gb of building and storage, but users have a very simple process of "pick image, flash and boot".
 - Have a single maximally bootable image with the upstream kernel (for example, a RPi fat partition _and_ depth charge kernel partition _and_ rock64 uboot at lba 64). Any device not directly supported will have to have an external uboot provided to the device. Any device requiring a custom kernel can't be included.
- Have a single minimally bootable image (bring your own uboot, always). Then leave it up to the user to configure their board. (This seems like a user hostile regression).
- Leave bootable images for extra devices to downstream projects, while upstreaming custom kernels. Users might have to install another distro on their device, then nix, then build their particular image.
- Something else?

[rock64-nix]: https://github.com/thefloweringash/rock64-nix
[kevin-nix]: https://github.com/thefloweringash/kevin-nix
[rock64-uboot-in-image]: https://github.com/thefloweringash/rock64-nix/blob/164630f0a1a138c9018860af884648960884361b/sd-image-rockchip.nix#L96-L97
[depthcharge-partition]: https://github.com/thefloweringash/kevin-nix/blob/6589f2bc57a7126a4d99bbba77f25a5afa23f5f3/sd-image-depthcharge.nix#L105
[depthcharge-module]: https://github.com/thefloweringash/kevin-nix/blob/6589f2bc57a7126a4d99bbba77f25a5afa23f5f3/modules/depthcharge.nix#L46-L72
