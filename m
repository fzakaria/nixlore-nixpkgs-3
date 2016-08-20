From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add xf86-video-amdgpu
Date: Sat, 20 Aug 2016 01:52:46 +0000
Message-ID: <17682.c241171315@nixpkgs.nixlore.dev>
In-Reply-To: <17682@nixpkgs.nixlore.dev>
References: <17682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17682#issuecomment-241171315
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a branch with the driver, just add:

`services.xserver.videoDrivers = [ "amdgpu" "modesetting" ]`

and possibly:

`boot.blacklistedKernelModules = [ "radeon" ];`

I have an R9 290, so I also needed a custom kernel (4.7) with:

```
  boot.kernelPackages = with pkgs;
    let self = linuxPackagesFor (pkgs.linuxPackages_latest.kernel.override { extraConfig = "DRM_AMDGPU_CIK y"; }) self; in self;
```
