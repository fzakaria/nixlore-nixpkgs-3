From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Wed, 04 Dec 2019 05:07:21 +0000
Message-ID: <73804.c561478929@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-561478929
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some extra tests I've done on an "optimus laptop". Basically a laptop that has an integrated intel GPU and also an NVIDIA RTX 2070 GPU.

In the beginning the laptop has the same problem with `xserver.videoDrivers = [ "nvidia" ];`. Basically X server doesn't start, and also nvidia-smi showed that the GPUs were at P0 state.

One thing that fixed this was `xserver.videoDrivers = [ "intel" "nvidia" ];`. This solve the problem for the laptop. The X server started and the NVIDIA GPU is now at P8 state.

One thing that I'm confused about all of this. Is that I'm using Optimus at all. For example all of these options: https://nixos.org/nixos/options.html#optimus are irrelevant for the server. I'm not interested in shutting down the discrete GPUs when I'm not using them.

However for the laptop, I have not enabled any of these optimus settings either. But it appears that the laptop is capable of using intel for rendering and nvidia for compute in this case.

Am I right in guessing that enabling optimus would also potentially allow nvidia to render some windows (atm for the server/laptop, nvidia cannot be used to render, only compute). According to wikipedia:

> Since driver version 435 the proprietary driver supports render offloading of a single window. It creates a virtual display where the dGPU renders to, which will be displayed in the window on the ma in screen for offloaded application.[10] As of October 2019 this requires usage of the xorg development branch, since needed modifications are not yet released.

Unfortunately for the server, having just `xserver.videoDrivers = [ "intel" "nvidia" ];` is not sufficient to start the xserver.

This may be relevant: https://github.com/NixOS/nixpkgs/pull/66601 and will probably be the default method for any optimus laptops in the future.
