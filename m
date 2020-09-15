From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Tue, 15 Sep 2020 03:10:41 +0000
Message-ID: <75079.c692435799@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-692435799
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I'm new to Nix, is there a way to add `linuxPackages.nvidia_x11` and `LD_LIBRARY_PATH` as __runtime__ dependencies for `pytorchWithCuda`, on `nixpkgs` level?

Just ran into this problem on a headless nixos installation and first used the `shellHook`, then the `hardware.opengl.enable` - both work. However, given that `nvidia-smi` indicated no error even without `hardware.opengl.enable` option, I expected just requesting `pytorchWithCuda` in `shell.nix` to be sufficient to get things going.

Thanks
