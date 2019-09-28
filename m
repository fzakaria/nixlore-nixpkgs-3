From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change ISO image defaults
Date: Sat, 28 Sep 2019 20:58:09 +0000
Message-ID: <67305.c536224937@nixpkgs.nixlore.dev>
In-Reply-To: <67305@nixpkgs.nixlore.dev>
References: <67305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67305#issuecomment-536224937
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having checked the kernel source, we don't need to add blacklisting for the nouveau driver as an option I think. In the off chance a platform is found that nomodeset is not enough, they can edit the command line themselves to do it.

`nomodeset` should be enough for most cases.

https://github.com/torvalds/linux/blob/a2953204b576ea3ba4afd07b917811d50fc49778/drivers/video/console/vgacon.c#L112-L124
https://github.com/torvalds/linux/blob/a2953204b576ea3ba4afd07b917811d50fc49778/drivers/gpu/drm/nouveau/nouveau_drm.c#L1256-L1263

It short circuits the driver initialization at pretty much the earliest moment possible.
