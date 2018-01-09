From: "currymj" <currymj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen flicker on boot with Nvidia proprietary graphics
Date: Tue, 09 Jan 2018 00:45:56 +0000
Message-ID: <30788.c356143817@nixpkgs.nixlore.dev>
In-Reply-To: <30788@nixpkgs.nixlore.dev>
References: <30788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30788#issuecomment-356143817
X-GitHub-Login: currymj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, Bumblebee solved this problem but created issues when trying to use CUDA.

I was able to solve it another way, which might be useful for other people on desktops running into this issue who don't want to use Bumblebee:

In `configuration.nix`, I just have the standard

```
services.xserver.videoDrivers=['nvidia'];
```

And nothing else. The key is that I've made sure my monitor is plugged in to the GPU rather than the motherboard (on my machine, they are horizontal HDMI and DisplayPort rather than vertical, in a different location on the back of the case). I also went into the BIOS and switched the primary display to PCIE. This combination seems to allow me to sidestep the integrated graphics even though there's no explicit setting to turn them off.
