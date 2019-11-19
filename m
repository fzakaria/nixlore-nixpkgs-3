From: "rimmington" <rimmington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X fails to start with modeset(0): failed to set mode: Invalid argument
Date: Tue, 19 Nov 2019 03:15:51 +0000
Message-ID: <61125.c555313493@nixpkgs.nixlore.dev>
In-Reply-To: <61125@nixpkgs.nixlore.dev>
References: <61125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61125#issuecomment-555313493
X-GitHub-Login: rimmington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into the same error message with 19.09 on a Dell XPS 15 9560, which has a couple of video devices (Intel + NVIDIA GP107M). Had to fall back to 19.03.

This could be a separate issue, since the kernel patch identified as the root cause the FDO bug doesn't appear to be applied to the upstream 4.19.84 kernel.

Relevant config:

```
  hardware = {
    nvidia.optimus_prime = {
      enable = true;
      nvidiaBusId = "PCI:1:0:0";
      intelBusId = "PCI:2:0:0";
    };
    nvidia.modesetting.enable = true;
    opengl.driSupport32Bit = true;
  };
  services.xserver.videoDrivers = [ "nvidia" ];
  nixpkgs.config.allowUnfree = true;
```
