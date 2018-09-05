From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Wed, 05 Sep 2018 23:26:54 +0000
Message-ID: <45030.c418913377@nixpkgs.nixlore.dev>
In-Reply-To: <45030@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#issuecomment-418913377
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding of  nixpkgs is very limited, and so my patch is not that good.

I did not change the build process:
Before version 391, the 32bit libraries were packages in a different archive, so they were copied from that package.
With my changes the 23bit libs are collected from the i686 "build" of the same x64 archive. See [this line](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/video/nvidia.nix#L26).
It depends on "building" for i686 to get the 32bit libraries. So I assume that the assert will break this.

I see now, that packages can have multiple outputs. So adding an output for `lib32` would be better then using ` pkgs_i686` set.

I will try that later today
