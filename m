From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Sun, 15 Sep 2019 19:07:02 +0000
Message-ID: <68265.c531590987@nixpkgs.nixlore.dev>
In-Reply-To: <68265@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#issuecomment-531590987
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I'll look into this. I dimly remember having a similar issue, and fixing it in my own config. I just have to figure out which part is the fix :p

Scratchpad for ideas on what could be going on:

* Cross reference the overlays available on my working sdcard vs non-working. Possibly it's working due to manual artifacts flying around in the boot partition?
* The vc4 overlay doesn't seem to get installed in the boot builder -- makes some sense, as it's not required for boot.
* When I originally posted on this, I suggested using the video driver `fbdev` -- maybe this one works without vc4, and `modesetting` requires the latter to be functional?
* `pkgs/os-specific/linux/device-tree/raspberrypi.nix` looks like it needs an update, which I missed. What is the purpose of this file?

Update 1:

* I was testing `gdm` with `fbdev`. This doesn't work (permission error). `slim` and `fbdev` does!
* My working sd card *does* have copies of overlay dtds flying about. Likely I copied the whole firmware over in the early stages when I was trying to get it booting at all.
