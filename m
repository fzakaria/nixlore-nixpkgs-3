From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia.nix provides wrong udev when nvidia is card1
Date: Thu, 14 May 2020 10:31:32 +0000
Message-ID: <87788.c628545273@nixpkgs.nixlore.dev>
In-Reply-To: <87788@nixpkgs.nixlore.dev>
References: <87788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87788#issuecomment-628545273
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is the line, where the nvidiaX file is created.
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/video/nvidia.nix#L298

Ubuntu is calling nvidia-smi to create the node files
https://github.com/tseliot/nvidia-graphics-drivers/blob/435/debian/71-nvidia.rules#L22
But there is a pull request to stop doing it, because it is a workaround https://github.com/tseliot/nvidia-graphics-drivers/pull/35
see https://bugs.launchpad.net/nvidia-drivers-ubuntu/+bug/1839309
