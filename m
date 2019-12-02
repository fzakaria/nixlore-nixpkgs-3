From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Mon, 02 Dec 2019 02:34:34 +0000
Message-ID: <73804.c560202044@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-560202044
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdedetrich That problem doesn't exist on my pure-nvidia systems, that is systems that don't have an intel onboard video card. In those systems, my monitors are connected directly to the NVIDIA cards.

But this problem is for a server that has intel onboard graphics with a VGA connector that I use to connect to the screen. While the 4 GPUs have nothing connected to them since they are only used for compute.

And in my situation even if I have `intel` and `nvidia` added as video drivers, my X server still doesn't start.

At the moment, there are 2 problems. 

* X server doesn't start
* 4th GPU only appears after running `sudo nvidia-smi`
