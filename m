From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu-pro: 16.40 -> 16.50
Date: Thu, 05 Jan 2017 22:12:37 +0000
Message-ID: <21502.c270772845@nixpkgs.nixlore.dev>
In-Reply-To: <21502@nixpkgs.nixlore.dev>
References: <21502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21502#issuecomment-270772845
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@plchldr Thanks for the help.  Are you comfortable pulling this branch and building from the git repo?  If not, I can walk you through that.

The relevant bits of my config are:
```
  nixpkgs.config.allowUnfree = true;
```
```
  boot.kernelPackages = pkgs.linuxPackages_latest;
```
use latest kernel (4.8.13 currently on my branch).
```
  services.xserver.videoDrivers = [ "amdgpu-pro" ];
```

That should be it.  I have to build my kernel with `DRM_AMDGPU_CIK=y` for CI support, but yours should be fine on a stock kernel.

If you try it on a different kernel version and get errors building the kernel module, just let me know which version it is and I'll take a look.

Once it's running, just test as much of [GL, vdpau, vulkan, OpenCL] as you can.
