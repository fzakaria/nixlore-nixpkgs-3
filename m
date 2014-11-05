From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Live CD on USB stick doesn't work on Mac
Date: Wed, 05 Nov 2014 00:32:58 +0000
Message-ID: <4828.c61740988@nixpkgs.nixlore.dev>
In-Reply-To: <4828@nixpkgs.nixlore.dev>
References: <4828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4828#issuecomment-61740988
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be the latest: http://hydra.nixos.org/build/16701154

On Wed, Nov 5, 2014 at 12:56 AM, bobvanderlinden notifications@github.com
wrote:

> Hmm, strange. What image did you use specifically?
> 
> I have tried this on a Macbook Air using a USB drive and a (USB) CD drive.
> From what I can remember, when booting it using USB it showed up one boot
> entry (EFI) and for CD it showed 2, one of which was named "Windows". I
> guess the "Windows" boot-entry was a non-EFI one.
> This was however before Hydra generated the image (locally created).
> 
> I just searched for the image on Hydra and found this one the most recent:
> http://hydra.nixos.org/build/16660233#tabs-summary
> 
> However, that one doesn't seem to be using syslinux/isolinux at all. From
> the build steps it seems it is still using grub:
> http://hydra.nixos.org/build/16660233#tabs-buildsteps
> 
> I'm not totally familiar with Hydra yet, so I'm not sure I'm looking at
> the right place.
> 
> It might be a good idea to build the image yourself with the latest
> version from nixpkgs:
> 
> nix-build nixos/release.nix -A iso_minimal.x86_64-linux
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4828#issuecomment-61737392.

## 

www.debian.org - The Universal Operating System
