From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use zstd for ISO and SD images
Date: Sun, 14 Jun 2020 18:56:26 +0000
Message-ID: <85947.c643807284@nixpkgs.nixlore.dev>
In-Reply-To: <85947@nixpkgs.nixlore.dev>
References: <85947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85947#issuecomment-643807284
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

±0 for the SD image compression scheme. Hopefully no one is in a situation where using `zstd` is much harder than `bzip`.

* * *

Now, I misunderstood the change when I was reading the code, and was building in parallel. The following was written under the assumption that the isos were now default to being compressed.

This should now be read as a warning for someone that wants to change the `compressImage` default to `true` for the ISO image.

-1 for the ISO image being compressed with `zstd`, or compressed further at all. In fact, the only reason the SD image was compressed was because it grew to a bit over the size limits of Hydra.

Compressing the iso image needs changes at *other places* in the NixOS infrastructure, and documentation. I'm not sure what will happen with the mirror scripts, reading them makes me think it should end up copying the right thing.

The website [would need changes](https://github.com/NixOS/nixos-homepage/blob/b43251e06d2e6a46daa7cb41efb09675e391d226/download.tt#L110-L127).

The [docs would need to be adjusted](https://github.com/NixOS/nixpkgs/blob/b0ccd6dd16909c8639c2d9bee7dd2a2a0ac74c30/nixos/doc/manual/installation/installing-usb.xml#L1-L40).

And, furthermore, the iso is already compressed using squashfs. Sure, it's not *as compressed* as this fancy currently in vogue compression, but it is compressed already. The squashfs settings maybe can be looked at to change the compression settings, though.

Note that I have no issues with `zstd` per se, but with needlessly compressing the iso. It is a usability annoyance, at best.
