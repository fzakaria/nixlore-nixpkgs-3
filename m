From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Thu, 10 Jan 2019 00:50:26 +0000
Message-ID: <22014.c452928670@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-452928670
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anderslundstedt yes, I successfully booted NixOS from USB without SD card on a Raspberry Pi 3B (not +).

Could you elaborate on "it does not boot"?

[With a specific USB drive (Cruzer Edge 32GB from Sandisk) it would fail with u-boot detecting zero USB devices and the error message "unable to get device descriptor (error -110)"](https://logs.nix.samueldr.com/nixos-aarch64/2018-09-14#1536888916-1536891376;). I am not 100% positive, but I remember it worked with other drives, one I'm unsure of, and a *Samsung 64GB BAR Plus*.

Noting here, as it's relevant, the way the Raspberry Pi images is built is that it first boots into u-boot, which boots into the (mainline) kernel, so it's possible that a display that works fine with another Raspberry Pi distribution has troubles being initialized by our image (that's a certainty, I have a display here with issues).

If you have serial output, could you confirm that at least u-boot starts, and share the error message it returns?

Alternatively, could you confirm the image work on an SD card for you? That's a much more usual way to boot, and such is pretty well tested. If somehow your image doesn't boot on an SD card for you, there might be something else than USB boot at play here.
