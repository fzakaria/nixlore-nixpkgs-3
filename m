From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build nvidia-x11 on unstable
Date: Fri, 29 Nov 2019 11:38:06 +0000
Message-ID: <74523.c559762460@nixpkgs.nixlore.dev>
In-Reply-To: <74523@nixpkgs.nixlore.dev>
References: <74523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74523#issuecomment-559762460
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it looks like 435.21 does not support linux 5.4.
The release notes of 440.31 have some notes of fixing this error https://www.nvidia.com/Download/driverResults.aspx/153226/

> Updated the Module.symvers sanity check, which is part of the NVIDIA kernel module build process, to accommodate the recent addition of a new field in the Module.symvers file format. This fixes the error "The Module.symvers file is missing [...]" seen during driver installation or DKMS rebuilds with Linux 5.4 RC kernels.
Fixed kernel module build problems with Linux kernel 5.4.0 release candidates.

If you can stay on linux 5.3 for now, you can try
```
nix-build '<nixos>' -A linuxPackages_5_3.nvidia_x11
```
Or try this branch: https://github.com/NixOS/nixpkgs/pull/73167
