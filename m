From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Live CD on USB stick doesn't work on Mac
Date: Tue, 04 Nov 2014 23:56:39 +0000
Message-ID: <4828.c61737392@nixpkgs.nixlore.dev>
In-Reply-To: <4828@nixpkgs.nixlore.dev>
References: <4828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4828#issuecomment-61737392
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, strange. What image did you use specifically?

I have tried this on a Macbook Air using a USB drive and a (USB) CD drive. From what I can remember, when booting it using USB it showed up one boot entry (EFI) and for CD it showed 2, one of which was named "Windows". I guess the "Windows" boot-entry was a non-EFI one.
This was however before Hydra generated the image (locally created).

I just searched for the image on Hydra and found this one the most recent: http://hydra.nixos.org/build/16660233#tabs-summary

However, that one doesn't seem to be using syslinux/isolinux at all. From the build steps it seems it is still using grub: http://hydra.nixos.org/build/16660233#tabs-buildsteps

I'm not totally familiar with Hydra yet, so I'm not sure I'm looking at the right place.

It might be a good idea to build the image yourself with the latest version from nixpkgs:

```
nix-build nixos/release.nix -A iso_minimal.x86_64-linux
```
